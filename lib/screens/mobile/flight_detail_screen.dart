import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'seat_selection_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Detalle del vuelo y resumen de la tarifa antes de elegir asiento.
class FlightDetailScreen extends StatelessWidget {
  const FlightDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MobileScaffold(
      title: 'Tu vuelo, en detalle',
      subtitle: 'Revisa tu viaje antes de continuar',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const StepIndicator(active: 0),
          const SizedBox(height: 12),
          const BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MIÉ. 18 NOV 2026',
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '10:30',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'MEX',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.flight, color: LightColors.primary),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '13:45',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'CUN',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Turista Flex',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10),
                Text('1 maleta de cabina de 10 kg'),
                SizedBox(height: 8),
                Text('1 maleta documentada de 23 kg'),
                SizedBox(height: 8),
                Text('Cambios sin cargo, aplica diferencia'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const BorderCard(
            child: Column(
              children: [
                PriceRow('Tarifa base', '\$2,150'),
                PriceRow('TUA e impuestos', '\$700'),
                PriceRow('Asiento estándar', 'Incluido'),
                Divider(),
                PriceRow('Total · MXN', '\$2,850', bold: true),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SeatSelectionScreen()),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LightColors.accent,
              foregroundColor: LightColors.text,
              minimumSize: const Size.fromHeight(54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Elegir mi asiento',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      selectedIndex: 1,
      onBack: () => Navigator.pop(context),
    );
  }
}
