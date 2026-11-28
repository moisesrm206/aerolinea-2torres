import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'flight_detail_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Resultados de vuelo para la búsqueda seleccionada.
class FlightResultsScreen extends StatelessWidget {
  const FlightResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return MobileScaffold(
      title: 'México → Cancún',
      subtitle: 'Solo ida · 1 adulto · Turista',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const DateSelector(),
          const SizedBox(height: 8),
          const Text(
            '3 vuelos · 18 nov 2026',
            style: TextStyle(color: LightColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 12),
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
          const SizedBox(height: 12),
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
          const SizedBox(height: 12),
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
        ],
      ),
      selectedIndex: 1,
      onBack: () => Navigator.pop(context),
    );
  }
}
