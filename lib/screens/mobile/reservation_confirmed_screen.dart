import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Confirmación final de la reservación.
class ReservationConfirmedScreen extends StatelessWidget {
  const ReservationConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MobileScaffold(
      title: 'Confirmación',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        children: [
          const StepIndicator(active: 2),
          const SizedBox(height: 20),
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: LightColors.primary),
            ),
            child: const Icon(
              Icons.check,
              size: 32,
              color: LightColors.primary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            '¡Nos vamos a Cancún!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: LightColors.text,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          const BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CÓDIGO DE RESERVA'),
                Text(
                  'A7K9Q2',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Divider(),
                PriceRow('Pasajera', 'Valeria Morales'),
                PriceRow('Asiento', '12A · Ventanilla'),
                PriceRow('Total pagado', '\$2,850 MXN', bold: true),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () =>
                Navigator.popUntil(context, (route) => route.isFirst),
            style: FilledButton.styleFrom(
              backgroundColor: LightColors.accent,
              foregroundColor: LightColors.text,
              minimumSize: const Size.fromHeight(54),
            ),
            child: const Text('Ver mi reserva'),
          ),
        ],
      ),
      selectedIndex: 1,
    );
  }
}
