import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';
import 'widgets/payment_widgets.dart';

/// Pantalla: Pago rechazado (Figma node 72:26).
class PaymentDeclinedScreen extends StatelessWidget {
  const PaymentDeclinedScreen({
    super.key,
    this.seat = '12A',
    this.flightNumber = 'AE 204',
    this.route = 'MEX → CUN',
    this.date = '18 nov 2026',
    this.totalPrice = '\$2,850',
    this.bookingCode = 'A7K9Q2',
  });

  final String seat;
  final String flightNumber;
  final String route;
  final String date;
  final String totalPrice;
  final String bookingCode;

  void _retry(BuildContext context) {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'No se aprobó tu pago',
      subtitle: 'Puedes intentarlo de nuevo con otro método',
      onBack: () => Navigator.pop(context),
      bottomNavIndex: 1,
      onBottomNavSelect: (index) {
        if (index == 0) {
          Navigator.popUntil(context, (route) => route.isFirst);
        } else {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text('Sección disponible próximamente.')),
            );
        }
      },
      children: [
        const SimulationNotice(
          badge: 'PAGO RECHAZADO · SIMULACIÓN',
          message: 'Resultado de demostración; no se conecta a una entidad bancaria.',
          backgroundColor: LightColors.warningBackground,
          badgeColor: LightColors.warningText,
          messageColor: LightColors.warningText,
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Tu reserva sigue pendiente',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '$bookingCode · $flightNumber\n$date · $route · Asiento $seat',
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                '$totalPrice MXN',
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 30,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'No se realizó ningún cargo. El ticket no se emite hasta que el pago sea aprobado.',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              Text(
                '¿Qué puedes hacer?',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              SizedBox(height: 10),
              Text(
                'Revisa los datos de prueba o selecciona PayPal, efectivo u otra tarjeta.\n\n'
                'La retención del asiento termina el 17 nov a las 20:00; después deberás consultar disponibilidad.',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        PrimaryActionButton(
          label: 'Reintentar pago',
          onPressed: () => _retry(context),
        ),
        const SizedBox(height: 10),
        PrimaryActionButton(
          label: 'Elegir otro método',
          background: LightColors.surface,
          foreground: LightColors.text,
          onPressed: () => _retry(context),
        ),
      ],
    );
  }
}
