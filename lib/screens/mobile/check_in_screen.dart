import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_cliente_controller.dart';
import '../../models/pase_abordar.dart';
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
    this.paseExistente,
    this.originCode = 'MEX',
    this.originCity = 'Ciudad de México',
    this.destinationCode = 'CUN',
    this.destinationCity = 'Cancún',
    this.duration = '2 h 15 min',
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

  /// Pase ya emitido para esta reservación. Si no es nulo, el check-in ya se
  /// hizo y la pantalla solo permite consultar el pase.
  final PaseAbordar? paseExistente;

  final String originCode;
  final String originCity;
  final String destinationCode;
  final String destinationCity;
  final String duration;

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

  bool _enviando = false;

  String _posicionAsiento(String s) {
    if (s.isEmpty) return '';
    final l = s.substring(s.length - 1).toUpperCase();
    if (l == 'A' || l == 'F') return 'Ventanilla';
    if (l == 'C' || l == 'D') return 'Pasillo';
    return 'Centro';
  }

  String get _horarios {
    final l1 = [
      if ((widget.departureTime ?? '').isNotEmpty)
        'Salida ${widget.departureTime}',
      if ((widget.boardingTime ?? '').isNotEmpty)
        'Abordaje ${widget.boardingTime}',
    ].join(' · ');
    final l2 = [
      if ((widget.gateCloses ?? '').isNotEmpty)
        'Cierre de puerta ${widget.gateCloses}',
      if ((widget.terminal ?? '').isNotEmpty) 'Terminal ${widget.terminal}',
      if ((widget.gate ?? '').isNotEmpty) 'Puerta ${widget.gate}',
    ].join(' · ');
    return [l1, l2].where((s) => s.isNotEmpty).join('\n');
  }

  /// Navega al resumen del check-in conservando el pase emitido.
  void _irACompletado(PaseAbordar pase) {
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
          codigoQr: pase.codigoQr,
          originCode: widget.originCode,
          originCity: widget.originCity,
          destinationCode: widget.destinationCode,
          destinationCity: widget.destinationCity,
          duration: widget.duration,
        ),
      ),
    );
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

            if (widget.paseExistente != null) ...[
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2E9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text(
                  'CHECK-IN YA REALIZADO'
                  '${(widget.reservationCode ?? '').isEmpty ? '' : ' · ${widget.reservationCode}'}',
                  style: const TextStyle(
                    color: LightColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    height: 1.4,
                  ),
                ),
              ),
              const SizedBox(height: 18),
            ],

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
                        '$_currentSeat · ${_posicionAsiento(_currentSeat)}',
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
          
            Text(
              _horarios,
              style: const TextStyle(
                color: LightColors.text,
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),

            // Acciones
            PrimaryActionButton(
              label: _enviando
                  ? 'Guardando...'
                  : widget.paseExistente != null
                      ? 'Ver pase de abordar'
                      : 'Confirmar check-in',
              onPressed: () async {
                if (_enviando) return;

                final paseExistente = widget.paseExistente;
                if (paseExistente != null) {
                  _irACompletado(paseExistente);
                  return;
                }

                setState(() => _enviando = true);
                final controller = context.read<HomeClienteController>();
                PaseAbordar? pase;
                try {
                  pase = await controller.hacerCheckIn(
                    reservacionId: widget.reservacionId,
                    idVuelo: widget.idVuelo,
                    pasajeroNombre: widget.passenger,
                  );
                } catch (e) {
                  debugPrint('Error en el check-in: $e');
                }

                if (!context.mounted) return;
                if (pase == null) {
                  setState(() => _enviando = false);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(
                        controller.error ??
                            'No se pudo completar el check-in.',
                      ),
                    ),
                  );
                  return;
                }
                _irACompletado(pase);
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
