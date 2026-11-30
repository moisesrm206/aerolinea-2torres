import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_cliente_controller.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'check_in_completado_screen.dart';
import 'seat_selection_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Check-in · Datos del pasajero (Figma node 72:18).
class CheckInScreen extends StatefulWidget {
  const CheckInScreen({
    super.key,
    this.passenger = 'Valeria Morales',
    this.document = 'Pasaporte · G12345678',
    this.expiration = '12 abr 2030',
    this.seat = '12A',
    this.flightNumber = 'AE 204',
    this.route = 'MEX → CUN',
    this.date = '18 nov 2026',
    this.reservacionId,
    this.idVuelo,
    this.departureTime,
    this.arrivalTime,
    this.terminal,
    this.gate,
    this.boardingTime,
    this.gateCloses,
    this.reservationCode,
    this.group = '3',
  });

  final String passenger;
  final String document;
  final String expiration;
  final String seat;
  final String flightNumber;
  final String route;
  final String date;

  final String? reservacionId;
  final String? idVuelo;
  final String? departureTime;
  final String? arrivalTime;
  final String? terminal;
  final String? gate;
  final String? boardingTime;
  final String? gateCloses;
  final String? reservationCode;

  final String group;

  @override
  State<CheckInScreen> createState() => _CheckInScreenState();
}

class _CheckInScreenState extends State<CheckInScreen> {
  late String _currentSeat;

  @override
  void initState() {
    super.initState();
    _currentSeat = widget.seat;
  }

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
                  onTap: () => Navigator.pop(context),
                  child: const FigmaAsset(
                    'arrow_left',
                    size: 22,
                    color: LightColors.text,
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Haz tu check-in',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        '${widget.flightNumber} · ${widget.date} · ${widget.route}',
                        style: const TextStyle(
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

            // Aviso de pasos
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: LightColors.navIndicator,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                '01 Pasajero   ·   02 Revisión   ·   03 Pase',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 18),

            // Tarjeta: Confirma tus datos
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Confirma tus datos',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _FieldRow(
                    label: 'Nombre del pasajero',
                    value: widget.passenger,
                  ),
                  const SizedBox(height: 14),
                  _FieldRow(label: 'Documento', value: widget.document),
                  const SizedBox(height: 14),
                  _FieldRow(label: 'Vencimiento', value: widget.expiration),
                  const SizedBox(height: 14),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Asiento asignado',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        '$_currentSeat · Ventanilla',
                        style: const TextStyle(
                          color: LightColors.text,
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () async {
                      final asiento = await Navigator.push<String>(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SeatSelectionScreen(
                            flightNumber: widget.flightNumber,
                            route: widget.route,
                            date: widget.date,
                            seat: _currentSeat,
                            passenger: widget.passenger,
                            flightId: widget.idVuelo,
                            reservacionId: widget.reservacionId,
                            bookingCode: widget.reservationCode,
                          ),
                        ),
                      );
                      if (!mounted || asiento == null) return;
                      setState(() => _currentSeat = asiento);
                    },
                    child: const Text(
                      'Cambiar asiento',
                      style: TextStyle(
                        color: LightColors.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Tarjeta: Equipaje incluido
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Text(
                    'Equipaje incluido',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    '1 pieza de cabina · hasta 10 kg\n1 pieza documentada · hasta 23 kg',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Entrega tu maleta en mostrador. El peso se valida en el aeropuerto; los excedentes pueden generar un cargo.',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: LightColors.navIndicator,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Confirmo que mis datos son correctos y que no transporto artículos prohibidos.',
                      style: TextStyle(
                        color: LightColors.primary,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Información de horarios
            const Text(
              'Salida 10:30 · Abordaje 09:50\nCierre de puerta 10:10 · Terminal 2 · Puerta 12',
              style: TextStyle(
                color: LightColors.text,
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),

            // Acciones
            PrimaryActionButton(
              label: 'Confirmar check-in',
              onPressed: () async {
                final controller = context.read<HomeClienteController>();
                await controller.hacerCheckIn(
                  reservacionId: widget.reservacionId,
                  idVuelo: widget.idVuelo,
                  pasajeroNombre: widget.passenger,
                );
                if (!mounted) return;
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => CheckInCompletadoScreen(
                      passenger: widget.passenger,
                      seat: _currentSeat,
                      group: widget.group,
                      flightNumber: widget.flightNumber,
                      route: widget.route,
                      departureTime: widget.departureTime ?? '',
                      arrivalTime: widget.arrivalTime ?? '',
                      date: widget.date,
                      terminal: widget.terminal ?? '',
                      gate: widget.gate ?? '',
                      boardingTime: widget.boardingTime ?? '',
                      gateCloses: widget.gateCloses ?? '',
                      reservationCode: widget.reservationCode ?? '',
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 10),
            PrimaryActionButton(
              label: 'Guardar y salir',
              background: LightColors.surface,
              foreground: LightColors.text,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }
}

class _FieldRow extends StatelessWidget {
  const _FieldRow({required this.label, required this.value});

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
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: LightColors.background,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: LightColors.border),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
