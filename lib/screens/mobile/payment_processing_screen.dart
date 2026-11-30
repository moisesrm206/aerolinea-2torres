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

/// Pantalla: Procesando tu pago (Figma node 56:510).
class PaymentProcessingScreen extends StatefulWidget {
  const PaymentProcessingScreen({
    super.key,
    this.methodName = 'Tarjeta de prueba · Visa 4242',
    this.seat = '12A',
    this.passenger = 'Pasajero',
    this.flightNumber = 'AE 204',
    this.route = 'MEX → CUN',
    this.date = '18 nov 2026',
    this.totalPrice = '\$2,850',
    this.bookingCode = 'A7K9Q2',
    this.reservacionId,
    this.method = PaymentMethod.card,
  });

  final String methodName;
  final String seat;
  final String passenger;
  final String flightNumber;
  final String route;
  final String date;
  final String totalPrice;
  final String bookingCode;
  final String? reservacionId;
  final PaymentMethod method;

  @override
  State<PaymentProcessingScreen> createState() =>
      _PaymentProcessingScreenState();
}

class _PaymentProcessingScreenState extends State<PaymentProcessingScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _rotationController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _rotationController.dispose();
    super.dispose();
  }

  Future<void> _onApproved() async {
    final controller = context.read<HomeClienteController>();
    final metodo = switch (widget.method) {
      PaymentMethod.card => 'Tarjeta',
      PaymentMethod.cash => 'Efectivo',
      PaymentMethod.transfer => 'Transferencia',
      PaymentMethod.paypal => 'PayPal',
    };
    final registrado = await controller.registrarPago(
      idReservacion: widget.reservacionId ?? '',
      metodo: metodo,
      monto:
          double.tryParse(
            widget.totalPrice.replaceAll(RegExp(r'[^0-9.]'), ''),
          ) ??
          0,
    );
    if (!mounted) return;
    if (!registrado) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.error ?? 'No se pudo registrar el pago de prueba.',
          ),
        ),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => ReservationConfirmedScreen(
          passenger: widget.passenger,
          seat: widget.seat,
          flightNumber: widget.flightNumber,
          route: widget.route,
          date: widget.date,
          reservationCode: widget.bookingCode,
          totalPagado: widget.totalPrice,
        ),
      ),
    );
  }

  Future<void> _onDeclined() async {
    final controller = context.read<HomeClienteController>();
    final liberada = await controller.rechazarPagoDePrueba(
      widget.reservacionId ?? '',
    );
    if (!mounted) return;
    if (!liberada) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            controller.error ?? 'No se pudo liberar la reservación.',
          ),
        ),
      );
      return;
    }
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentDeclinedScreen(
          seat: widget.seat,
          flightNumber: widget.flightNumber,
          route: widget.route,
          date: widget.date,
          totalPrice: widget.totalPrice,
          bookingCode: widget.bookingCode,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Procesando tu pago',
      subtitle: '${widget.bookingCode} · ${widget.totalPrice} MXN',
      onBack: () => Navigator.pop(context),
      children: [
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
              'Estamos comprobando tu operación\nde prueba por ${widget.totalPrice} MXN.',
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
                '${widget.flightNumber} · ${widget.route}',
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 10),
              PriceRow(
                'Salida y asiento',
                '${widget.date} · ${widget.seat}',
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 10),
              PriceRow(
                'Importe',
                '${widget.totalPrice} MXN',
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
              label: 'Marcar pago de prueba aprobado',
              onPressed: _onApproved,
            ),
            const SizedBox(height: 10),
            PrimaryActionButton(
              label: 'Marcar pago de prueba rechazado',
              background: LightColors.dangerBackground,
              foreground: LightColors.dangerText,
              onPressed: _onDeclined,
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
      ],
    );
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
