import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'mis_vuelos_screen.dart';
import 'pase_de_abordar_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Check-in completado (Figma node 72:22) · FLUJO REAL
class CheckInCompletadoScreen extends StatelessWidget {
  const CheckInCompletadoScreen({
    super.key,
    this.passenger = 'Valeria Morales',
    this.seat = '12A',
    this.group = 'Grupo 3',
    this.flightNumber = 'AE 204',
    this.route = 'Ciudad de México → Cancún',
    this.departureTime = '10:30',
    this.arrivalTime = '13:45',
    this.date = '18 nov 2026',
    this.terminal = '2',
    this.gate = '12',
    this.boardingTime = '09:50',
    this.gateCloses = '10:10',
    this.reservationCode = 'A7K9Q2',
    this.totalPagado = '\$2,850 MXN',
    this.codigoQr = '',
    this.originCode = 'MEX',
    this.originCity = 'Ciudad de México',
    this.destinationCode = 'CUN',
    this.destinationCity = 'Cancún',
    this.duration = '2 h 15 min',
  });

  final String passenger;
  final String seat;
  final String group;
  final String flightNumber;
  final String route;
  final String departureTime;
  final String arrivalTime;
  final String date;
  final String terminal;
  final String gate;
  final String boardingTime;
  final String gateCloses;
  final String reservationCode;
  final String totalPagado;

  /// Contenido real del QR emitido en el check-in. Si está vacío, el pase
  /// reconstruye el código a partir de los datos del vuelo.
  final String codigoQr;

  final String originCode;
  final String originCity;
  final String destinationCode;
  final String destinationCity;
  final String duration;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          children: [
            // Cabecera móvil
            Row(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
                      (route) => route.isFirst,
                    );
                  },
                  child: const FigmaAsset('arrow_left', size: 22, color: LightColors.text),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Todo listo para abordar',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Tu check-in se completó correctamente',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Aviso de confirmación
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2E9),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                'CHECK-IN CONFIRMADO · $reservationCode',
                style: const TextStyle(
                  color: LightColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Tarjeta de detalles del vuelo
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    route,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$departureTime → $arrivalTime',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '$date · $flightNumber · Horas locales',
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),

                  _DataRow(label: 'Pasajera', value: passenger),
                  const SizedBox(height: 10),
                  _DataRow(label: 'Asiento · Grupo', value: '$seat · $group'),
                  const SizedBox(height: 10),
                  _DataRow(
                    label: terminal.isEmpty ? 'Puerta' : 'Terminal · Puerta',
                    value: terminal.isEmpty ? gate : '$terminal · $gate',
                  ),
                  const SizedBox(height: 10),
                  _DataRow(
                    label: 'Abordaje · Cierre de puerta',
                    value: '$boardingTime · $gateCloses',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Antes de salir
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Antes de salir',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    'Tu pase está disponible en Mis vuelos. Guárdalo para consultarlo sin conexión.\n\nSi documentas equipaje, acude al mostrador para registrar su peso y obtener tu etiqueta.',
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

            // Acciones
            PrimaryActionButton(
              label: 'Ver pase de abordar',
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => PaseDeAbordarScreen(
                      passenger: passenger,
                      seat: seat,
                      group: group,
                      flightNumber: flightNumber,
                      date: date,
                      bookingCode: reservationCode,
                      departureTime: departureTime,
                      arrivalTime: arrivalTime,
                      terminal: terminal,
                      gate: gate,
                      boardingTime: boardingTime,
                      gateCloseTime: gateCloses,
                      codigoQr: codigoQr,
                      originCode: originCode,
                      originCity: originCity,
                      destinationCode: destinationCode,
                      destinationCity: destinationCity,
                      duration: duration,
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            PrimaryActionButton(
              label: 'Volver a Mis vuelos',
              background: LightColors.surface,
              foreground: LightColors.text,
              onPressed: () {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
                  (route) => route.isFirst,
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}



