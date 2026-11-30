import 'package:flutter/material.dart';

import '../../models/cancelacion_resumen.dart';
import '../../services/cancelacion_service.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'cancellation_policies_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

const _meses = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
];

String _dinero(double v) {
  final entero = v.truncate().toString().replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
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

String _fechaCorta(DateTime? d) =>
    d == null ? '' : '${d.day} ${_meses[d.month - 1]} ${d.year}';

String _duracion(int m) => m <= 0 ? '' : '${m ~/ 60} h ${m % 60} min';

/// Pantalla: Detalle de reserva cancelada (Figma node 4:11510).
///
/// Con [reservacionId] lee la cancelación guardada en Firestore. Sin él usa
/// los datos de demostración (galería de Figma).
class DetalleReservaCanceladaScreen extends StatefulWidget {
  const DetalleReservaCanceladaScreen({
    super.key,
    this.reservacionId,
    this.reservationCode = 'B4R8N6',
    this.destination = 'Guadalajara',
    this.flightNumber = 'AE 116',
    this.date = 'DOM, 22 NOV 2026',
    this.passenger = 'Valeria Morales',
    this.fare = 'Turista Flex',
    this.paidAmount = r'$3,200 MXN',
    this.cancellationFee = r'$0 MXN',
    this.refundAmount = r'$3,200 MXN',
    this.paymentMethod = 'Visa terminación 4242',
    this.cancellationDate = '17 nov 2026',
    this.voucherCode = 'C-18462',
  });

  final String? reservacionId;
  final String reservationCode;
  final String destination;
  final String flightNumber;
  final String date;
  final String passenger;
  final String fare;
  final String paidAmount;
  final String cancellationFee;
  final String refundAmount;
  final String paymentMethod;
  final String cancellationDate;
  final String voucherCode;

  @override
  State<DetalleReservaCanceladaScreen> createState() =>
      _DetalleReservaCanceladaScreenState();
}

class _DetalleReservaCanceladaScreenState
    extends State<DetalleReservaCanceladaScreen> {
  late Future<CancelacionResumen> _futuro;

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
      itinerario: 'MEX 10:00 → GDL 11:20',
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
      comprobante: widget.voucherCode,
      fechaCancelacion: DateTime.tryParse('2026-11-17'),
      cancelada: true,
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
                if (cargando)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 48),
                    child: Center(child: CircularProgressIndicator()),
                  )
                else if (snap.hasError || resumen == null)
                  BorderCard(
                    child: Text(
                      'No se pudo cargar la reservación.\n${snap.error ?? ''}',
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 14,
                        height: 1.4,
                      ),
                    ),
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
    final real =
        widget.reservacionId != null && widget.reservacionId!.isNotEmpty;
    final fechaTxt = _fechaCorta(r.fechaCancelacion);
    final cancelacion = fechaTxt.isNotEmpty
        ? fechaTxt
        : (real ? 'fecha no disponible' : widget.cancellationDate);
    final comprobante = r.comprobante.isNotEmpty
        ? r.comprobante
        : (real ? 'sin folio' : widget.voucherCode);
    final duracion = _duracion(r.duracionMin);

    return [
      // Encabezado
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
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Detalle de reserva',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Reserva ${r.codigo} · ${r.destino}',
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                    height: 1.28,
                  ),
                ),
              ],
            ),
          ),
          const Icon(Icons.more_vert, size: 22, color: LightColors.text),
        ],
      ),
      const SizedBox(height: 20),

      // Confirmación de cancelación
      Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: const Color(0xFFE3F2E8),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: const Color(0xFF235A46)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.check_circle_outline,
                  color: Color(0xFF164C3B),
                  size: 24,
                ),
                SizedBox(width: 10),
                Text(
                  'Cancelación confirmada',
                  style: TextStyle(
                    color: Color(0xFF164C3B),
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            Text(
              real
                  ? (fechaTxt.isNotEmpty
                        ? 'Cancelaste este viaje el $cancelacion. Tu reembolso '
                              'está en proceso y no necesitas hacer nada más.'
                        : 'Cancelaste este viaje. Tu reembolso está en proceso '
                              'y no necesitas hacer nada más.')
                  : 'Cancelaste este viaje el $cancelacion. Tu reembolso está '
                        'en proceso y no necesitas hacer nada más.',
              style: const TextStyle(
                color: Color(0xFF164C3B),
                fontSize: 13,
                height: 1.28,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              'Comprobante de cancelación · $comprobante',
              style: const TextStyle(
                color: Color(0xFF164C3B),
                fontSize: 11,
                fontWeight: FontWeight.w600,
                height: 1.28,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),

      // Tarjeta Itinerario cancelado
      BorderCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  '${r.fecha.toUpperCase()} · ${r.numeroVuelo}',
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                    height: 1.28,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: LightColors.dangerBackground,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: const Text(
                    'Cancelada',
                    style: TextStyle(
                      color: LightColors.dangerText,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),

            // Segmento de vuelo
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.horaSalida,
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                    Text(
                      r.origenCodigo,
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        height: 1.28,
                      ),
                    ),
                    Text(
                      r.origenCiudad,
                      style: const TextStyle(
                        color: LightColors.muted,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
                Column(
                  children: [
                    Text(
                      duracion,
                      style: const TextStyle(
                        color: LightColors.muted,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Icon(
                      Icons.flight_takeoff,
                      size: 20,
                      color: LightColors.primary,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Directo',
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      r.horaLlegada,
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 27,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                    Text(
                      r.destinoCodigo,
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        height: 1.28,
                      ),
                    ),
                    Text(
                      r.destinoCiudad,
                      style: const TextStyle(
                        color: LightColors.muted,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            const Divider(color: LightColors.border, height: 1),
            const SizedBox(height: 14),

            _DataLine(label: 'Pasajera', value: r.pasajero),
            const SizedBox(height: 10),
            _DataLine(label: 'Tarifa', value: r.tarifa),
          ],
        ),
      ),
      const SizedBox(height: 20),

      // Tarjeta Tu reembolso
      BorderCard(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tu reembolso',
              style: TextStyle(
                color: LightColors.text,
                fontSize: 18,
                fontWeight: FontWeight.w700,
                height: 1.28,
              ),
            ),
            const SizedBox(height: 14),
            _DataLine(label: 'Importe pagado', value: _dinero(r.importePagado)),
            const SizedBox(height: 10),
            _DataLine(
              label: 'Cargo por cancelación',
              value: _dinero(r.penalizacion),
            ),
            const SizedBox(height: 14),
            const Divider(color: LightColors.border, height: 1),
            const SizedBox(height: 14),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total a reembolsar',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                Text(
                  _dinero(r.montoReembolso),
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(
                  Icons.credit_card,
                  size: 20,
                  color: LightColors.primary,
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        r.metodoPago,
                        style: const TextStyle(
                          color: LightColors.text,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          height: 1.28,
                        ),
                      ),
                      const Text(
                        'Se verá reflejado en 5 a 10 días hábiles.',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 12,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),

      // Gestión de reserva
      Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFD4E5D9),
          borderRadius: BorderRadius.circular(12),
        ),
        child: const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.cancel_outlined, size: 18, color: LightColors.muted),
            SizedBox(width: 8),
            Text(
              'Cancelar reserva',
              style: TextStyle(
                color: LightColors.muted,
                fontSize: 14,
                fontWeight: FontWeight.w600,
                height: 1.28,
              ),
            ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      const Text(
        'Esta opción ya no está disponible: reserva cancelada.',
        textAlign: TextAlign.center,
        style: TextStyle(color: LightColors.muted, fontSize: 11, height: 1.28),
      ),
      const SizedBox(height: 14),

      // Descargar comprobante
      InkWell(
        onTap: () {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Descargando comprobante $comprobante...'),
              backgroundColor: LightColors.primary,
            ),
          );
        },
        borderRadius: BorderRadius.circular(12),
        child: Container(
          height: 54,
          width: double.infinity,
          decoration: BoxDecoration(
            color: const Color(0xFFE3F2E8),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.download_outlined,
                size: 19,
                color: LightColors.primary,
              ),
              SizedBox(width: 10),
              Text(
                'Descargar comprobante',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),

      // Ayuda y políticas
      const Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.headset_mic_outlined,
            size: 17,
            color: LightColors.primary,
          ),
          SizedBox(width: 7),
          Text(
            '¿Necesitas ayuda con tu reembolso?',
            style: TextStyle(
              color: LightColors.primary,
              fontSize: 13,
              fontWeight: FontWeight.w600,
              height: 1.28,
            ),
          ),
        ],
      ),
      const SizedBox(height: 12),
      GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const CancellationPoliciesScreen(),
            ),
          );
        },
        child: const Text(
          'Ver políticas de cancelación y reembolso',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: LightColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1.28,
            decoration: TextDecoration.underline,
          ),
        ),
      ),
    ];
  }
}

class _DataLine extends StatelessWidget {
  const _DataLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 14,
            height: 1.28,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}
