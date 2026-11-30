import 'package:aerolinea/models/ReservacionResumen.dart';
import 'package:aerolinea/services/ReservacionResumenService.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_cliente_controller.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'payment_declined_screen.dart';
import 'reservation_confirmed_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';
import 'widgets/payment_widgets.dart';

String _dinero(double v) {
  final entero = v.truncate().toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
  final dec = v - v.truncate();
  if (dec == 0) return '\$$entero';
  return '\$$entero.${(dec * 100).round().toString().padLeft(2, '0')}';
}

/// Pantalla: Procesando tu pago (Figma node 56:510).
/// Recibe el ID de la reservación y carga el resto desde Firestore.
class PaymentProcessingScreen extends StatefulWidget {
  const PaymentProcessingScreen({
    super.key,
    required this.reservacionId,
    this.methodName = 'Tarjeta de prueba · Visa 4242',
    this.method = PaymentMethod.card,
  });

  final String reservacionId;
  final String methodName;
  final PaymentMethod method;

  @override
  State<PaymentProcessingScreen> createState() =>
      _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _rotationController;
  late Future<ReservacionResumen> _futuro;
  bool _procesando = false;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
    _futuro = ReservacionResumenService().cargar(widget.reservacionId);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  void _recargar() {
    setState(() {
      _futuro = ReservacionResumenService().cargar(widget.reservacionId);
    });
  }

  void _mostrar(String mensaje) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensaje)));
  }

  Future<void> _onApproved(ReservacionResumen r) async {
    if (_procesando) return;
    if (r.total <= 0) {
      debugPrint('Pago: total inválido (${r.total}) en reservación ${r.id}');
      _mostrar(
        'La reservación no tiene un importe válido. '
        'Revisa que se haya guardado el total.',
      );
      return;
    }

    setState(() => _procesando = true);
    final controller = context.read<HomeClienteController>();
    final metodo = switch (widget.method) {
      PaymentMethod.card => 'Tarjeta',
      PaymentMethod.cash => 'Efectivo',
      PaymentMethod.transfer => 'Transferencia',
      PaymentMethod.paypal => 'PayPal',
    };
    final registrado = await controller.registrarPago(
      idReservacion: r.id,
      metodo: metodo,
      monto: r.total,
    );
    if (!mounted) return;
    setState(() => _procesando = false);
    if (!registrado) {
      _mostrar(controller.error ?? 'No se pudo registrar el pago de prueba.');
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ReservationConfirmedScreen(
          reservacionId: r.id,
          passenger: r.pasajero,
          seat: r.asiento,
          flightNumber: r.vueloNumero,
          route: r.ruta,
          date: r.fecha,
          reservationCode: r.codigo,
          totalPagado: _dinero(r.total),
        ),
      ),
    );
  }

  Future<void> _onDeclined(ReservacionResumen r) async {
    if (_procesando) return;
    setState(() => _procesando = true);
    final controller = context.read<HomeClienteController>();
    final liberada = await controller.rechazarPagoDePrueba(r.id);
    if (!mounted) return;
    setState(() => _procesando = false);
    if (!liberada) {
      _mostrar(controller.error ?? 'No se pudo liberar la reservación.');
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentDeclinedScreen(
          seat: r.asiento,
          flightNumber: r.vueloNumero,
          route: r.ruta,
          date: r.fecha,
          totalPrice: _dinero(r.total),
          bookingCode: r.codigo,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ReservacionResumen>(
      future: _futuro,
      builder: (context, snap) {
        final r = snap.data;
        final cargando = snap.connectionState != ConnectionState.done;

        return FlowScaffold(
          title: 'Procesando tu pago',
          subtitle: r == null ? '' : '${r.codigo} · ${_dinero(r.total)} MXN',
          onBack: () => Navigator.pop(context),
          children: [
            if (cargando)
              const Padding(
                padding: EdgeInsets.all(48),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (snap.hasError || r == null)
              Column(
                children: [
                  const SizedBox(height: 24),
                  const Text(
                    'No se pudo cargar tu reservación.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: LightColors.text, fontSize: 15),
                  ),
                  const SizedBox(height: 16),
                  PrimaryActionButton(
                    label: 'Reintentar',
                    onPressed: _recargar,
                  ),
                ],
              )
            else
              ..._contenido(r),
          ],
        );
      },
    );
  }

  List<Widget> _contenido(ReservacionResumen r) {
    final total = _dinero(r.total);

    return [
      const SimulationNotice(
        badge: 'PAGO DE PRUEBA',
        message: 'No se está realizando ninguna operación bancaria.',
      ),
      const SizedBox(height: 24),
      Column(
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: LightColors.navIndicator,
              shape: BoxShape.circle,
              border: Border.all(color: LightColors.borderStrong),
            ),
            child: Center(
              child: RotationTransition(
                turns: _rotationController,
                child: const FigmaAsset(
                  'refresh_cw',
                  size: 34,
                  color: LightColors.primary,
                ),
              ),
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Validando tu pago',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: LightColors.text,
              fontSize: 28,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Estamos comprobando tu operación\nde prueba por $total MXN.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: LightColors.muted,
              fontSize: 14,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: Container(
              width: double.infinity,
              height: 6,
              color: LightColors.navIndicator,
              child: FractionallySizedBox(
                alignment: Alignment.centerLeft,
                widthFactor: 0.65,
                child: Container(color: LightColors.primary),
              ),
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Paso 2 de 3 · Validación en curso',
            style: TextStyle(
              color: LightColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              height: 1.28,
            ),
          ),
        ],
      ),
      const SizedBox(height: 24),
      BorderCard(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _ProcessingStepItem(
              number: '01',
              title: 'Método recibido',
              description: widget.methodName,
              isCompleted: true,
            ),
            const SizedBox(height: 16),
            const _ProcessingStepItem(
              number: '02',
              title: 'Validando la operación',
              description: 'Comprobación de pago en curso',
              isCompleted: true,
            ),
            const SizedBox(height: 16),
            const _ProcessingStepItem(
              number: '03',
              title: 'Confirmación pendiente',
              description: 'Se habilita solo con el pago aprobado',
              isCompleted: false,
            ),
          ],
        ),
      ),
      const SizedBox(height: 20),
      BorderCard(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PriceRow(
              'Vuelo',
              '${r.vueloNumero} · ${r.ruta}',
              labelSize: 14,
              valueSize: 14,
              valueWeight: FontWeight.w600,
            ),
            const SizedBox(height: 10),
            PriceRow(
              'Salida y asiento',
              '${r.fecha} · ${r.asiento}',
              labelSize: 14,
              valueSize: 14,
              valueWeight: FontWeight.w600,
            ),
            const SizedBox(height: 10),
            PriceRow(
              'Importe',
              '$total MXN',
              labelSize: 17,
              valueSize: 17,
              valueWeight: FontWeight.w700,
            ),
          ],
        ),
      ),
      const SizedBox(height: 24),
      Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const Text(
            'Resultado de pago de prueba',
            style: TextStyle(
              color: LightColors.text,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 4),
          const Text(
            'Elige un resultado para comprobar el flujo.',
            style: TextStyle(
              color: LightColors.muted,
              fontSize: 12,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 14),
          PrimaryActionButton(
            label: _procesando
                ? 'Procesando...'
                : 'Marcar pago de prueba aprobado',
            onPressed: () => _onApproved(r),
          ),
          const SizedBox(height: 10),
          PrimaryActionButton(
            label: 'Marcar pago de prueba rechazado',
            background: LightColors.dangerBackground,
            foreground: LightColors.dangerText,
            onPressed: () => _onDeclined(r),
          ),
        ],
      ),
      const SizedBox(height: 12),
      const Text(
        'Solo un pago aprobado permite confirmar la reserva.',
        textAlign: TextAlign.center,
        style: TextStyle(
          color: LightColors.muted,
          fontSize: 12,
          height: 1.28,
        ),
      ),
    ];
  }
}

class _ProcessingStepItem extends StatelessWidget {
  const _ProcessingStepItem({
    required this.number,
    required this.title,
    required this.description,
    required this.isCompleted,
  });

  final String number;
  final String title;
  final String description;
  final bool isCompleted;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          number,
          style: TextStyle(
            color: isCompleted ? LightColors.primary : LightColors.muted,
            fontSize: 16,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: isCompleted ? LightColors.text : LightColors.muted,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  color: LightColors.muted,
                  fontSize: 12,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}