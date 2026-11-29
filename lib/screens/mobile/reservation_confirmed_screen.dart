import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Confirmación final de la reservación.
class ReservationConfirmedScreen extends StatelessWidget {
  const ReservationConfirmedScreen({super.key});

  void _copyCode(BuildContext context) {
    Clipboard.setData(const ClipboardData(text: 'A7K9Q2'));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Código de reserva copiado.')),
      );
  }

  void _goHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Confirmación',
      onBack: () => Navigator.pop(context),
      bottomNavIndex: 1,
      onBottomNavSelect: (index) {
        if (index == 0) {
          _goHome(context);
        } else {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text('Sección disponible próximamente.')),
            );
        }
      },
      children: [
        const BookingProgress(active: 2),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: LightColors.navIndicator,
                  border: Border.all(color: LightColors.borderStrong),
                ),
                child: const Center(
                  child: FigmaAsset(
                    'check',
                    size: 34,
                    color: LightColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                '¡Nos vamos a Cancún!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Tu reserva está confirmada y pagada.\n'
                'El siguiente capítulo comienza aquí.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 14,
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
              Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'CÓDIGO DE RESERVA',
                          style: TextStyle(
                            color: LightColors.muted,
                            fontSize: 11,
                            height: 1.28,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'A7K9Q2',
                          style: TextStyle(
                            color: LightColors.primary,
                            fontSize: 29,
                            fontWeight: FontWeight.w700,
                            height: 1.28,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _copyCode(context),
                    child: const SizedBox(
                      width: 22,
                      height: 22,
                      child: FigmaAsset('copy', size: 22),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: LightColors.navBorder),
              const SizedBox(height: 16),
              const PriceRow(
                'Pasajera',
                'Valeria Morales',
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              const PriceRow(
                'Asiento',
                '12A · Ventanilla',
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              const PriceRow(
                'Total pagado',
                '\$2,850 MXN',
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const FlightSummaryCard(),
        const SizedBox(height: 20),
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FigmaAsset('mail_check', size: 22),
            SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tu itinerario ya está en tu correo',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'valeria.morales@email.com',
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
        const SizedBox(height: 20),
        PrimaryActionButton(
          label: 'Ver mi reserva',
          onPressed: () => _goHome(context),
        ),
        const SizedBox(height: 10),
        PrimaryActionButton(
          label: 'Volver al inicio',
          background: LightColors.navIndicator,
          foreground: LightColors.primary,
          onPressed: () => _goHome(context),
        ),
        const SizedBox(height: 10),
        const Text(
          'Documentación disponible el 17 nov a las 10:30.',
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
