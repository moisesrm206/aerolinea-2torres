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

  void _volverAlInicio(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'No se aprobó tu pago',
      subtitle: 'No se realizó ningún cargo',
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
          badge: 'PAGO DE PRUEBA RECHAZADO',
          message: 'No se realizó ningún cargo; los asientos fueron liberados.',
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
                'La reservación fue rechazada',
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
                'Los asientos volvieron a estar disponibles. Inicia una nueva búsqueda para reservarlos de nuevo.',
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
                'Puedes volver a buscar este vuelo y consultar la disponibilidad actual antes de iniciar una nueva reservación.',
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
          label: 'Volver a buscar vuelos',
          onPressed: () => _volverAlInicio(context),
        ),
      ],
    );
  }
}
