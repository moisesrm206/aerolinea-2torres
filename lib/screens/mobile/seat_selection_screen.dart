import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'reservation_confirmed_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Selección de asiento dentro del flujo de reservación.
class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

const _seatLetters = ['A', 'B', 'C', 'D', 'E', 'F'];
const _seatGap = 7.0;
const _aisleWidth = 25.0;
const _seatRows = [
  (number: '10', occupied: ['B', 'E']),
  (number: '11', occupied: ['A', 'B', 'F']),
  (number: '12', occupied: ['C', 'D']),
  (number: '13', occupied: ['B', 'E', 'F']),
  (number: '14', occupied: ['A', 'C', 'E']),
  (number: '15', occupied: ['B', 'D', 'F']),
];

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  String _selectedSeat = '12A';

  String get _seatPosition {
    final letter = _selectedSeat.substring(_selectedSeat.length - 1);
    if (letter == 'A' || letter == 'F') return 'Ventanilla';
    if (letter == 'C' || letter == 'D') return 'Pasillo';
    return 'Centro';
  }

  String get _seatZone {
    final row = int.tryParse(_selectedSeat.substring(0, 2)) ?? 12;
    return row <= 12 ? 'Zona delantera' : 'Zona trasera';
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Tu lugar en las nubes',
      subtitle: 'AE 204 · MEX → CUN · 18 nov 2026',
      onBack: () => Navigator.pop(context),
      children: [
        const BookingProgress(active: 1, labels: ['Vuelo', 'Asiento', 'Pago']),
        const SizedBox(height: 20),
        _PassengerCard(seat: _selectedSeat),
        const SizedBox(height: 20),
        const _SeatLegend(),
        const SizedBox(height: 20),
        _Cabin(
          selectedSeat: _selectedSeat,
          onSeatTap: (seat) => setState(() => _selectedSeat = seat),
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$_selectedSeat · $_seatPosition',
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                    Text(
                      'Turista · $_seatZone',
                      style: const TextStyle(
                        color: LightColors.muted,
                        fontSize: 12,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
              const Text(
                'Incluido',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Row(
          children: [
            Expanded(
              child: Text(
                'Total del viaje',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 14,
                  height: 1.28,
                ),
              ),
            ),
            Text(
              '\$2,850 MXN',
              style: TextStyle(
                color: LightColors.text,
                fontSize: 22,
                fontWeight: FontWeight.w700,
                height: 1.28,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        PrimaryActionButton(
          label: 'Continuar al pago',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ReservationConfirmedScreen(),
            ),
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Tarjeta, PayPal, efectivo o transferencia · Demo',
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

class _PassengerCard extends StatelessWidget {
  const _PassengerCard({required this.seat});

  final String seat;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LightColors.navIndicator,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: LightColors.borderStrong),
      ),
      child: Row(
        children: [
          const FigmaAsset('user_round', size: 22),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Valeria',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Asiento estándar incluido',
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
            seat,
            style: const TextStyle(
              color: LightColors.primary,
              fontSize: 23,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

class _SeatLegend extends StatelessWidget {
  const _SeatLegend();

  @override
  Widget build(BuildContext context) {
    return const Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Flexible(
          child: _LegendItem(
            label: 'Disponible',
            color: LightColors.surface,
            border: LightColors.seatAvailableBorder,
          ),
        ),
        SizedBox(width: 8),
        Flexible(
          child: _LegendItem(
            label: 'Ocupado',
            color: LightColors.seatOccupied,
            border: LightColors.seatOccupied,
          ),
        ),
        SizedBox(width: 8),
        Flexible(
          child: _LegendItem(
            label: 'Tu selección',
            color: LightColors.accent,
            border: LightColors.primary,
          ),
        ),
      ],
    );
  }
}

class _LegendItem extends StatelessWidget {
  const _LegendItem({
    required this.label,
    required this.color,
    required this.border,
  });

  final String label;
  final Color color;
  final Color border;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 14,
          height: 14,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: border),
          ),
        ),
        const SizedBox(width: 6),
        Flexible(
          child: Text(
            label,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: LightColors.muted,
              fontSize: 11,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}

class _Cabin extends StatelessWidget {
  const _Cabin({required this.selectedSeat, required this.onSeatTap});

  final String selectedSeat;
  final ValueChanged<String> onSeatTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(24, 18, 24, 24),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(48),
          bottom: Radius.circular(20),
        ),
        border: Border.all(color: LightColors.borderStrong),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // El frame mide 412 dp: los asientos son de 35 × 38 con pasillos de
          // 7 dp. En pantallas angostas se reduce el asiento para que la fila
          // completa quepa sin desbordar.
          const fixedWidth = _seatGap * 6 + _aisleWidth;
          final seatWidth = ((constraints.maxWidth - fixedWidth) / 6).clamp(
            22.0,
            35.0,
          );
          final seatHeight = seatWidth * 38 / 35;
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FigmaAsset('plane', size: 17),
                  SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      'Parte delantera · A320',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 11),
              _ColumnHeaders(seatWidth: seatWidth),
              const SizedBox(height: 11),
              for (var index = 0; index < _seatRows.length; index++) ...[
                _SeatRow(
                  number: _seatRows[index].number,
                  occupied: _seatRows[index].occupied.toSet(),
                  selectedSeat: selectedSeat,
                  onSeatTap: onSeatTap,
                  seatWidth: seatWidth,
                  seatHeight: seatHeight,
                ),
                if (index < _seatRows.length - 1) const SizedBox(height: 11),
              ],
              const SizedBox(height: 11),
              SizedBox(
                height: 20,
                child: Row(
                  children: [
                    const FigmaAsset(
                      'log_out',
                      size: 16,
                      color: LightColors.borderStrong,
                    ),
                    const Spacer(),
                    const Text(
                      'Salida de emergencia',
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 10,
                        height: 1.28,
                      ),
                    ),
                    const Spacer(),
                    Transform.flip(
                      flipX: true,
                      child: const FigmaAsset(
                        'log_out',
                        size: 16,
                        color: LightColors.borderStrong,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _ColumnHeaders extends StatelessWidget {
  const _ColumnHeaders({required this.seatWidth});

  final double seatWidth;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < 6; index++) ...[
          if (index == 3) ...[
            const SizedBox(width: _seatGap),
            const SizedBox(width: _aisleWidth),
            const SizedBox(width: _seatGap),
          ] else if (index > 0)
            const SizedBox(width: _seatGap),
          SizedBox(
            width: seatWidth,
            height: 22,
            child: Center(
              child: Text(
                _seatLetters[index],
                style: const TextStyle(
                  color: LightColors.muted,
                  fontSize: 11,
                  height: 1.28,
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}

class _SeatRow extends StatelessWidget {
  const _SeatRow({
    required this.number,
    required this.occupied,
    required this.selectedSeat,
    required this.onSeatTap,
    required this.seatWidth,
    required this.seatHeight,
  });

  final String number;
  final Set<String> occupied;
  final String selectedSeat;
  final ValueChanged<String> onSeatTap;
  final double seatWidth;
  final double seatHeight;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var index = 0; index < 6; index++) ...[
          if (index == 3) ...[
            const SizedBox(width: _seatGap),
            SizedBox(
              width: _aisleWidth,
              height: seatHeight,
              child: Center(
                child: Text(
                  number,
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 10,
                    height: 1.28,
                  ),
                ),
              ),
            ),
            const SizedBox(width: _seatGap),
          ] else if (index > 0)
            const SizedBox(width: _seatGap),
          _SeatTile(
            letter: _seatLetters[index],
            seatId: '$number${_seatLetters[index]}',
            occupied: occupied.contains(_seatLetters[index]),
            selected: selectedSeat == '$number${_seatLetters[index]}',
            onTap: onSeatTap,
            seatWidth: seatWidth,
            seatHeight: seatHeight,
          ),
        ],
      ],
    );
  }
}

class _SeatTile extends StatelessWidget {
  const _SeatTile({
    required this.letter,
    required this.seatId,
    required this.occupied,
    required this.selected,
    required this.onTap,
    required this.seatWidth,
    required this.seatHeight,
  });

  final String letter;
  final String seatId;
  final bool occupied;
  final bool selected;
  final ValueChanged<String> onTap;
  final double seatWidth;
  final double seatHeight;

  @override
  Widget build(BuildContext context) {
    final background = selected
        ? LightColors.accent
        : occupied
        ? LightColors.seatOccupied
        : LightColors.surface;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: occupied ? null : () => onTap(seatId),
      child: Container(
        width: seatWidth,
        height: seatHeight,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(7),
          border: Border.all(color: LightColors.borderStrong),
        ),
        child: selected
            ? const FigmaAsset('check', size: 18)
            : occupied
            ? const FigmaAsset('x', size: 13)
            : Text(
                letter,
                style: const TextStyle(
                  color: LightColors.primary,
                  fontSize: 11,
                  height: 1.28,
                ),
              ),
      ),
    );
  }
}
