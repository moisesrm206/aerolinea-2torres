import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_cliente_controller.dart';
import '../../models/cancelacion_resumen.dart';
import '../../services/cancelacion_service.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'detalle_reserva_cancelada_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

String _dinero(double v) {
  final entero = v
      .truncate()
      .toString()
      .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');
  final dec = v - v.truncate();
  final texto = dec == 0
      ? entero
      : '$entero.${(dec * 100).round().toString().padLeft(2, '0')}';
  return '\$$texto MXN';
}

double _monto(String texto) {
  final limpio = texto.replaceAll(RegExp(r'[^0-9.]'), '');
  return double.tryParse(limpio) ?? 0;
}

/// Pantalla: Confirmar cancelación de viaje (Figma node 72:14).
///
/// Con [reservacionId] carga los datos reales de Firestore. Sin él muestra
/// los datos de demostración (galería de Figma).
class ConfirmarCancelacionScreen extends StatefulWidget {
  const ConfirmarCancelacionScreen({
    super.key,
    this.reservacionId,
    this.reservationCode = 'B4R8N6',
    this.destination = 'Guadalajara',
    this.flightNumber = 'AE 116',
    this.date = 'Dom, 22 nov 2026',
    this.itinerary = 'MEX 10:00 → GDL 11:20',
    this.passenger = 'Valeria Morales',
    this.fare = 'Turista Flex',
    this.paidAmount = r'$3,200 MXN',
    this.cancellationFee = r'$0 MXN',
    this.refundAmount = r'$3,200 MXN',
    this.paymentMethod = 'Visa terminación 4242',
  });

  final String? reservacionId;
  final String reservationCode;
  final String destination;
  final String flightNumber;
  final String date;
  final String itinerary;
  final String passenger;
  final String fare;
  final String paidAmount;
  final String cancellationFee;
  final String refundAmount;
  final String paymentMethod;

  @override
  State<ConfirmarCancelacionScreen> createState() =>
      _ConfirmarCancelacionScreenState();
}

class _ConfirmarCancelacionScreenState
    extends State<ConfirmarCancelacionScreen> {
  late Future<CancelacionResumen> _futuro;
  bool _cancelando = false;

  @override
  void initState() {
    super.initState();
    _futuro = _cargar();
  }

  Future<CancelacionResumen> _cargar() {
    final id = widget.reservacionId;
    if (id == null || id.isEmpty) {
      return Future.value(_demo());
    }
    return CancelacionService().calcular(id);
  }

  CancelacionResumen _demo() {
    return CancelacionResumen(
      idReservacion: '',
      codigo: widget.reservationCode,
      destino: widget.destination,
      numeroVuelo: widget.flightNumber,
      fecha: widget.date,
      itinerario: widget.itinerary,
      pasajero: widget.passenger,
      tarifa: widget.fare,
      importePagado: _monto(widget.paidAmount),
      penalizacion: _monto(widget.cancellationFee),
      montoReembolso: _monto(widget.refundAmount),
      metodoPago: widget.paymentMethod,
      origenCodigo: 'MEX',
      origenCiudad: 'Ciudad de México',
      destinoCodigo: 'GDL',
      destinoCiudad: widget.destination,
      horaSalida: '10:00',
      horaLlegada: '11:20',
      duracionMin: 80,
    );
  }

  Future<void> _confirmar(CancelacionResumen resumen) async {
    if (_cancelando) return;
    final id = widget.reservacionId;

    if (id == null || id.isEmpty) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => const DetalleReservaCanceladaScreen(),
        ),
      );
      return;
    }

    setState(() => _cancelando = true);
    final controller = context.read<HomeClienteController>();
    final resultado = await controller.cancelarReservacion(idReservacion: id);

    if (!mounted) return;
    setState(() => _cancelando = false);

    if (resultado == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.error ?? 'No se pudo cancelar la reservación.',
          ),
        ),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DetalleReservaCanceladaScreen(reservacionId: id),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: FutureBuilder<CancelacionResumen>(
          future: _futuro,
          builder: (context, snap) {
            final cargando = snap.connectionState != ConnectionState.done;
            final resumen = snap.data;
            return ListView(
              padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
              children: [
                // Cabecera móvil
                Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const FigmaAsset(
                        'arrow_left',
                        size: 22,
                        color: LightColors.text,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            resumen?.cancelada == true
                                ? 'Reserva cancelada'
                                : '¿Cancelar este viaje?',
                            style: const TextStyle(
                              color: LightColors.text,
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            resumen?.cancelada == true
                                ? 'Consulta el reembolso procesado'
                                : 'Revisa el reembolso antes de confirmar',
                            style: const TextStyle(
                              color: LightColors.muted,
                              fontSize: 12,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                if (cargando)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (snap.hasError || resumen == null)
                  _ErrorBox(
                    mensaje:
                        'No se pudo cargar la reservación.\n${snap.error ?? ''}',
                  )
                else
                  ..._contenido(resumen),
              ],
            );
          },
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }

  List<Widget> _contenido(CancelacionResumen r) {
    return [
      // Tarjeta de la reserva
      BorderCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '${r.destino} · ${r.codigo}',
              style: const TextStyle(
                color: LightColors.text,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              '${r.numeroVuelo} · ${r.fecha}\n${r.itinerario}\n'
              '${r.pasajero} · ${r.tarifa}',
              style: const TextStyle(
                color: LightColors.text,
                fontSize: 14,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 18),

      // Resumen del reembolso
      BorderCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Resumen del reembolso',
              style: TextStyle(
                color: LightColors.text,
                fontSize: 17,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 14),
            _DataRow(label: 'Importe pagado', value: _dinero(r.importePagado)),
            const SizedBox(height: 12),
            _DataRow(
              label: 'Cargo por cancelación',
              value: _dinero(r.penalizacion),
            ),
            const SizedBox(height: 16),
            Text(
              'Recibirás ${_dinero(r.montoReembolso)}',
              style: const TextStyle(
                color: LightColors.text,
                fontSize: 24,
                fontWeight: FontWeight.w700,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              '${r.metodoPago} · 5 a 10 días hábiles después de aprobar '
              'la solicitud.',
              style: const TextStyle(
                color: LightColors.muted,
                fontSize: 13,
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 18),

      // Aviso de advertencia
      Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: r.cancelada
              ? const Color(0xFFE3F2E8)
              : LightColors.warningBackground,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Text(
          r.cancelada
              ? 'Esta reservación ya está cancelada. Puedes revisar el '
                    'comprobante y el reembolso en el detalle.'
              : 'Al confirmar se libera tu asiento y se invalida el ticket de '
                    'esta reserva. Esta acción no se puede deshacer.',
          style: TextStyle(
            color: r.cancelada
                ? const Color(0xFF164C3B)
                : LightColors.warningText,
            fontSize: 12,
            height: 1.4,
          ),
        ),
      ),
      const SizedBox(height: 12),

      // Texto explicativo
      Text(
        r.cancelada
            ? 'Reembolso procesado: ${_dinero(r.montoReembolso)} a '
                  '${r.metodoPago}.'
            : r.penalizacion <= 0
            ? 'Tu tarifa permite cancelar sin cargo. Enviaremos un '
                  'comprobante a tu correo.'
            : 'Se aplica un cargo según tu tarifa (${r.tarifa}). '
                  'Enviaremos un comprobante a tu correo.',
        style: const TextStyle(
          color: LightColors.muted,
          fontSize: 13,
          height: 1.4,
        ),
      ),
      const SizedBox(height: 24),

      // Acciones
      PrimaryActionButton(
        label: 'Conservar mi viaje',
        background: LightColors.surface,
        foreground: LightColors.text,
        onPressed: () => Navigator.pop(context),
      ),
      const SizedBox(height: 12),
      if (r.cancelada)
        PrimaryActionButton(
          label: 'Ver detalle de la cancelación',
          onPressed: () {
            final id = widget.reservacionId;
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (_) => id == null || id.isEmpty
                    ? const DetalleReservaCanceladaScreen()
                    : DetalleReservaCanceladaScreen(reservacionId: id),
              ),
            );
          },
        )
      else
        PrimaryActionButton(
          label: _cancelando ? 'Cancelando...' : 'Confirmar cancelación',
          background: const Color(0xFFA83042),
          foreground: Colors.white,
          onPressed: () => _confirmar(r),
        ),
    ];
  }
}

class _ErrorBox extends StatelessWidget {
  const _ErrorBox({required this.mensaje});

  final String mensaje;

  @override
  Widget build(BuildContext context) {
    return BorderCard(
      child: Text(
        mensaje,
        style: const TextStyle(
          color: LightColors.text,
          fontSize: 14,
          height: 1.4,
        ),
      ),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
