import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'seat_selection_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Detalle del vuelo y resumen de la tarifa antes de elegir asiento.
class FlightDetailScreen extends StatelessWidget {
  const FlightDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Tu vuelo, en detalle',
      subtitle: 'Revisa tu viaje antes de continuar',
      onBack: () => Navigator.pop(context),
      children: [
        const BookingProgress(active: 0),
        const SizedBox(height: 20),
        const FlightSummaryCard(),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Turista Flex',
                      style: TextStyle(
                        color: LightColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                  ),
                  Text(
                    'Ver condiciones',
                    style: TextStyle(
                      color: LightColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const _BenefitRow(
                icon: 'baggage_claim',
                label: '1 maleta de cabina de 10 kg',
              ),
              const SizedBox(height: 16),
              const _BenefitRow(
                icon: 'luggage',
                label: '1 maleta documentada de 23 kg',
              ),
              const SizedBox(height: 16),
              const _BenefitRow(
                icon: 'refresh_cw',
                label: 'Cambios sin cargo; aplica diferencia',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const BorderCard(
          padding: EdgeInsets.all(20),
          child: Row(
            children: [
              FigmaAsset('user_round', size: 22),
              SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Valeria Morales',
                      style: TextStyle(
                        color: LightColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        height: 1.28,
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Adulto · Datos verificados',
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 12,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                'Editar',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Resumen de precio',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 16),
              const PriceRow(
                'Tarifa base',
                '\$2,150',
                labelSize: 14,
                valueSize: 14,
              ),
              const SizedBox(height: 16),
              const PriceRow(
                'TUA e impuestos',
                '\$700',
                labelSize: 14,
                valueSize: 14,
              ),
              const SizedBox(height: 16),
              const PriceRow(
                'Asiento estándar',
                'Incluido',
                labelSize: 14,
                valueSize: 14,
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: LightColors.navBorder),
              const SizedBox(height: 16),
              const PriceRow(
                'Total · MXN',
                '\$2,850',
                labelSize: 14,
                valueSize: 18,
                bold: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        PrimaryActionButton(
          label: 'Elegir mi asiento',
          icon: 'arrow_right',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const SeatSelectionScreen()),
          ),
        ),
        const SizedBox(height: 10),
        const Text(
          'El precio incluye todos los impuestos. Sin cargos ocultos.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: LightColors.muted,
            fontSize: 11,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}

class _BenefitRow extends StatelessWidget {
  const _BenefitRow({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FigmaAsset(icon, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 13,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}
