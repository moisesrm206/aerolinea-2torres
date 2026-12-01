import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'estadisticas_personales_screen.dart';
import 'home_cliente_screen.dart';
import 'mi_perfil_screen.dart';
import 'mis_vuelos_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';
import 'widgets/payment_widgets.dart';

/// Pantalla: Pago rechazado (Figma node 72:26).
class PaymentDeclinedScreen extends StatelessWidget {
  const PaymentDeclinedScreen({
    super.key,
    this.seat = '',
    this.flightNumber = '',
    this.route = '',
    this.date = '',
    this.totalPrice = '',
    this.bookingCode = '',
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

  void _navegarAPestana(BuildContext context, Widget destino) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => destino),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final lineaSuperior = [
      bookingCode,
      flightNumber,
    ].where((s) => s.isNotEmpty).join(' · ');

    final lineaInferior = [
      date,
      route,
      if (seat.isNotEmpty) 'Asiento $seat',
    ].where((s) => s.isNotEmpty).join(' · ');

    return FlowScaffold(
      title: 'No se aprobó tu pago',
      subtitle: 'Simulación de cobro · No se realizó ningún cargo',
      onBack: () => _volverAlInicio(context),
      bottomNavIndex: 1,
      onBottomNavSelect: (index) {
        if (index == 0) {
          _navegarAPestana(context, const HomeClienteScreen());
        } else if (index == 1) {
          _navegarAPestana(context, const MisVuelosScreen());
        } else if (index == 2) {
          _navegarAPestana(context, const EstadisticasPersonalesScreen());
        } else if (index == 3) {
          _navegarAPestana(context, const MiPerfilScreen());
        }
      },
      children: [
        const SimulationNotice(
          badge: 'MODO DEMO · PAGO RECHAZADO',
          message:
              'Esta pantalla corresponde al entorno de pruebas. No se realizó ningún cargo y los asientos fueron liberados.',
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
              if (lineaSuperior.isNotEmpty || lineaInferior.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  [
                    if (lineaSuperior.isNotEmpty) lineaSuperior,
                    if (lineaInferior.isNotEmpty) lineaInferior,
                  ].join('\n'),
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
              if (totalPrice.isNotEmpty) ...[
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
              ],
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