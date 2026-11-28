import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'reservation_confirmed_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Selección de asiento dentro del flujo de reservación.
class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  String _selectedSeat = '12A';

  @override
  Widget build(BuildContext context) {
    final seats = [
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
    ];
    return MobileScaffold(
      title: 'Tu lugar en las nubes',
      subtitle: 'AE 204 · MEX → CUN · 18 nov 2026',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const StepIndicator(active: 1),
          const SizedBox(height: 12),
          BorderCard(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (var row = 0; row < seats.length; row++)
                  ...seats[row].asMap().entries.map((entry) {
                    final column = entry.key;
                    final seat = '${row + 10}${entry.value}';
                    if ((row + column) % 5 == 0) {
                      return const SizedBox(width: 48, height: 48);
                    }
                    final isSelected = seat == _selectedSeat;
                    return SizedBox(
                      width: 48,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => setState(() => _selectedSeat = seat),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isSelected
                              ? const Color(0xFFE3F2E8)
                              : LightColors.surface,
                          foregroundColor: LightColors.text,
                          side: BorderSide(
                            color: isSelected
                                ? LightColors.primary
                                : LightColors.border,
                            width: isSelected ? 2 : 1,
                          ),
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          entry.value,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF4FAF6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: LightColors.primary),
            ),
            child: Row(
              children: [
                const Icon(Icons.event_seat, color: LightColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '$_selectedSeat · Ventanilla',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Text('Incluido'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ReservationConfirmedScreen(),
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LightColors.accent,
              foregroundColor: LightColors.text,
              minimumSize: const Size.fromHeight(54),
            ),
            child: const Text(
              'Continuar al pago',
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
