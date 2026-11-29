import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'flight_detail_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Resultados de vuelo para la búsqueda seleccionada.
class FlightResultsScreen extends StatelessWidget {
  const FlightResultsScreen({super.key});

  void _goHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'México → Cancún',
      subtitle: 'Solo ida · 1 adulto · Turista',
      onBack: () => Navigator.pop(context),
      bottomNavIndex: 0,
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
        const DateSelector(),
        const SizedBox(height: 20),
        Row(
          children: [
            const Expanded(
              child: Text(
                '3 vuelos · 18 nov 2026',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 13,
                  height: 1.28,
                ),
              ),
            ),
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(content: Text('Filtros: próximamente.')),
                  );
              },
              child: const Row(
                children: [
                  FigmaAsset('sliders_horizontal', size: 17),
                  SizedBox(width: 6),
                  Text(
                    'Filtrar y ordenar',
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
          ],
        ),
        const SizedBox(height: 20),
        FlightResultCard(
          number: 'aera · AE 204',
          departure: '10:30',
          arrival: '13:45',
          price: '\$2,850',
          recommended: true,
          onSelect: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FlightDetailScreen()),
          ),
        ),
        const SizedBox(height: 14),
        FlightResultCard(
          number: 'aera · AE 208',
          departure: '13:45',
          arrival: '17:00',
          price: '\$3,120',
          onSelect: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FlightDetailScreen()),
          ),
        ),
        const SizedBox(height: 14),
        FlightResultCard(
          number: 'aera · AE 212',
          departure: '18:10',
          arrival: '21:25',
          price: '\$3,490',
          onSelect: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const FlightDetailScreen()),
          ),
        ),
        const SizedBox(height: 22),
        const Text(
          'Horarios locales de cada aeropuerto. Precio por adulto.',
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
