import 'package:aerolinea/screens/mobile/flight_detail_screen.dart';
import 'package:aerolinea/screens/mobile/flight_results_screen.dart';
import 'package:aerolinea/screens/mobile/reservation_confirmed_screen.dart';
import 'package:aerolinea/screens/mobile/seat_selection_screen.dart';
import 'package:aerolinea/styles/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        backgroundColor: const Color(0xFF888888),
        body: Center(
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _Frame(child: const FlightResultsScreen()),
              _Frame(child: const FlightDetailScreen()),
              _Frame(child: const SeatSelectionScreen()),
              _Frame(child: const ReservationConfirmedScreen()),
            ],
          ),
        ),
      ),
    ),
  );
}

class _Frame extends StatelessWidget {
  const _Frame({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: SizedBox(width: 412, height: 915, child: child),
    );
  }
}
