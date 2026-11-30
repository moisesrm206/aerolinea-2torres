import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_cliente_controller.dart';
import '../../models/aeronave.dart';
import '../../models/pasajero_reservacion.dart';
import '../../models/vuelo.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'payment_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Selección de asiento dentro del flujo de reservación.
class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({
    super.key,
    this.flightNumber = 'AE 204',
    this.route = 'MEX → CUN',
    this.date = '18 nov 2026',
    this.seat = '12A',
    this.passenger = 'Valeria Morales',
    this.reservacionId,
    this.bookingCode,
    this.vuelo,
    this.flightId,
    this.pasajeros,
    this.fareName,
    this.totalAmount,
  });

  final String flightNumber;
  final String route;
  final String date;
  final String seat;
  final String passenger;
  final String? reservacionId;
  final String? bookingCode;
  final Vuelo? vuelo;
  final String? flightId;
  final List<PasajeroReservacion>? pasajeros;
  final String? fareName;
  final double? totalAmount;

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

const _seatLetters = ['A', 'B', 'C', 'D', 'E', 'F'];
const _seatGap = 7.0;
const _aisleWidth = 25.0;

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  late String _selectedSeat;
  late final Future<_SeatData?> _seatDataFuture;
  late final List<PasajeroReservacion> _pasajeros;
  int _pasajeroActual = 0;
  bool _procesandoContinuar = false;

  @override
  void initState() {
    super.initState();
    _pasajeros = List.of(widget.pasajeros ?? const []);
    _selectedSeat = _pasajeros.isEmpty ? widget.seat : _pasajeros.first.asiento;
    _seatDataFuture = _cargarDatosAsientos();
  }

  Future<_SeatData?> _cargarDatosAsientos() async {
    final controller = context.read<HomeClienteController>();
    var vuelo = widget.vuelo;
    if (vuelo == null && widget.flightId != null) {
      vuelo = await controller.obtenerVueloPorId(widget.flightId!);
      if (vuelo == null) {
        throw StateError('No se encontró el vuelo ${widget.flightId}.');
      }
    }
    if (vuelo == null) return null;

    final aeronave = await controller.obtenerAeronavePorId(vuelo.idAeronave);
    if (aeronave == null) {
      throw StateError(
        'No se encontró la aeronave asociada al vuelo ${vuelo.numeroVuelo}.',
      );
    }
    if (aeronave.capacidadTotal <= 0) {
      throw StateError('La aeronave no tiene una capacidad válida.');
    }
    return _SeatData(vuelo: vuelo, aeronave: aeronave);
  }

  String get _seatPosition {
    if (_selectedSeat.isEmpty) return 'Selecciona un asiento';
    final letter = _selectedSeat.substring(_selectedSeat.length - 1);
    if (letter == 'A' || letter == 'F') return 'Ventanilla';
    if (letter == 'C' || letter == 'D') return 'Pasillo';
    return 'Centro';
  }

  String get _seatZone {
    if (_selectedSeat.isEmpty) return '';
    final row = int.tryParse(
      _selectedSeat.substring(0, _selectedSeat.length - 1),
    );
    if (row == null) return '';
    return row <= 12 ? 'Zona delantera' : 'Zona trasera';
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Tu lugar en las nubes',
      subtitle: '${widget.flightNumber} · ${widget.route} · ${widget.date}',
      onBack: () => Navigator.pop(context),
      children: [
        BookingProgress(
          active: widget.reservacionId == null ? 1 : 0,
          labels: widget.reservacionId == null
              ? const ['Vuelo', 'Asiento', 'Pago']
              : const ['Pasajero', 'Asiento', 'Pase'],
        ),
        const SizedBox(height: 20),
        _PassengerCard(
          seat: _selectedSeat,
          passenger: _pasajeros.isEmpty
              ? widget.passenger
              : _pasajeros[_pasajeroActual].nombreCompleto,
          passengerIndex: _pasajeros.isEmpty ? null : _pasajeroActual + 1,
          passengerCount: _pasajeros.isEmpty ? null : _pasajeros.length,
        ),
        const SizedBox(height: 20),
        const _SeatLegend(),
        const SizedBox(height: 20),
        FutureBuilder<_SeatData?>(
          future: _seatDataFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Padding(
                padding: EdgeInsets.all(32),
                child: Center(child: CircularProgressIndicator()),
              );
            }
            if (snapshot.hasError) {
              return BorderCard(
                child: Text(
                  'No se pudo cargar la disponibilidad de asientos: '
                  '${snapshot.error}',
                  style: const TextStyle(color: LightColors.text),
                ),
              );
            }
            final data = snapshot.data;
            if (data == null) {
              return const BorderCard(
                child: Text(
                  'No hay un vuelo asociado para consultar sus asientos.',
                  style: TextStyle(color: LightColors.text),
                ),
              );
            }
            final occupied = data.vuelo.asientosOcupados
                .map((seat) => seat.trim().toUpperCase())
                .where((seat) => seat.isNotEmpty)
                .toSet();
            if (_pasajeros.isEmpty && widget.seat.isNotEmpty) {
              occupied.remove(widget.seat.trim().toUpperCase());
            }
            for (var index = 0; index < _pasajeros.length; index++) {
              if (index != _pasajeroActual &&
                  _pasajeros[index].asiento.isNotEmpty) {
                occupied.add(_pasajeros[index].asiento.toUpperCase());
              }
            }
            return _Cabin(
              selectedSeat: _selectedSeat,
              occupiedSeats: occupied,
              capacity: data.aeronave.capacidadTotal,
              aircraftModel: data.aeronave.modelo,
              onSeatTap: _seleccionarAsiento,
            );
          },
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
                      [
                        if (widget.fareName != null)
                          _formatearEtiqueta(widget.fareName!),
                        if (_seatZone.isNotEmpty) _seatZone,
                      ].join(' · '),
                      style: const TextStyle(
                        color: LightColors.muted,
                        fontSize: 12,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
              if (widget.reservacionId == null)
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
        if (widget.reservacionId == null)
          Row(
            children: [
              const Expanded(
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
                widget.totalAmount == null
                    ? 'Importe no disponible'
                    : '${_formatearPrecio(widget.totalAmount!)} MXN',
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
            ],
          ),
        const SizedBox(height: 12),
        PrimaryActionButton(
          label: _procesandoContinuar
              ? 'Guardando...'
              : widget.reservacionId != null
              ? 'Confirmar cambio de asiento'
              : _pasajeros.isNotEmpty && _pasajeroActual < _pasajeros.length - 1
              ? 'Confirmar asiento y continuar'
              : 'Continuar al pago',
          onPressed: _continuar,
        ),
        const SizedBox(height: 12),
        const Text(
          'Tarjeta, PayPal, efectivo o transferencia · Pago de prueba',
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

  void _seleccionarAsiento(String seat) {
    setState(() {
      _selectedSeat = seat;
      if (_pasajeros.isNotEmpty) {
        _pasajeros[_pasajeroActual] = _pasajeros[_pasajeroActual].copyWith(
          asiento: seat,
        );
      }
    });
  }

  Future<void> _continuar() async {
    if (_procesandoContinuar) return;
    if (_selectedSeat.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Selecciona un asiento disponible.')),
      );
      return;
    }

    if (_pasajeros.isNotEmpty) {
      _pasajeros[_pasajeroActual] = _pasajeros[_pasajeroActual].copyWith(
        asiento: _selectedSeat,
      );
      final nextPassenger = _pasajeros.indexWhere(
        (passenger) => passenger.asiento.isEmpty,
      );
      if (nextPassenger >= 0) {
        setState(() {
          _pasajeroActual = nextPassenger;
          _selectedSeat = _pasajeros[nextPassenger].asiento;
        });
        return;
      }
    }

    if (widget.reservacionId != null) {
      setState(() => _procesandoContinuar = true);
      final controller = context.read<HomeClienteController>();
      final actualizado = await controller.cambiarAsiento(
        idReservacion: widget.reservacionId!,
        asiento: _selectedSeat,
      );
      if (!mounted) return;
      setState(() => _procesandoContinuar = false);
      if (!actualizado) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              controller.error ?? 'No se pudo guardar el cambio de asiento.',
            ),
          ),
        );
        return;
      }
      Navigator.pop(context, _selectedSeat);
      return;
    }

    final amount = widget.totalAmount;
    final vuelo = widget.vuelo;
    if (amount == null || vuelo == null || _pasajeros.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Faltan datos del vuelo, pasajeros o importe para crear la reserva.',
          ),
        ),
      );
      return;
    }
    final seats = _pasajeros.isEmpty
        ? _selectedSeat
        : _pasajeros.map((passenger) => passenger.asiento).join(', ');
    final passengers = _pasajeros.isEmpty
        ? widget.passenger
        : _pasajeros.map((passenger) => passenger.nombreCompleto).join(', ');
    setState(() => _procesandoContinuar = true);
    final controller = context.read<HomeClienteController>();
    final reservacionId = await controller.reservarVuelo(
      vuelo: vuelo,
      tarifaSeleccionada: widget.fareName ?? '',
      total: amount,
      pasajeros: _pasajeros,
    );
    if (!mounted) return;
    setState(() => _procesandoContinuar = false);
    if (reservacionId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(controller.error ?? 'No se pudo crear la reservación.'),
        ),
      );
      return;
    }
    final bookingCode = reservacionId.substring(0, 8).toUpperCase();
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentScreen(
          seat: seats,
          passenger: passengers,
          flightNumber: widget.flightNumber,
          route: widget.route,
          date: widget.date,
          basePrice: _formatearPrecio(amount),
          taxes: 'Incluidos',
          totalPrice: _formatearPrecio(amount),
          reservacionId: reservacionId,
          bookingCode: bookingCode,
        ),
      ),
    );
  }

  String _formatearEtiqueta(String value) {
    return value
        .replaceAll('_', ' ')
        .split(' ')
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

  String _formatearPrecio(double price) {
    final decimals = price == price.roundToDouble() ? 0 : 2;
    return '\$${price.toStringAsFixed(decimals)}';
  }
}

class _SeatData {
  const _SeatData({required this.vuelo, required this.aeronave});

  final Vuelo vuelo;
  final Aeronave aeronave;
}

class _PassengerCard extends StatelessWidget {
  const _PassengerCard({
    required this.seat,
    required this.passenger,
    this.passengerIndex,
    this.passengerCount,
  });

  final String seat;
  final String passenger;
  final int? passengerIndex;
  final int? passengerCount;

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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  passenger,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  passengerIndex == null || passengerCount == null
                      ? 'Asiento actual'
                      : 'Pasajero $passengerIndex de $passengerCount',
                  style: const TextStyle(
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
  const _Cabin({
    required this.selectedSeat,
    required this.occupiedSeats,
    required this.capacity,
    required this.aircraftModel,
    required this.onSeatTap,
  });

  final String selectedSeat;
  final Set<String> occupiedSeats;
  final int capacity;
  final String aircraftModel;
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
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const FigmaAsset('plane', size: 17),
                  const SizedBox(width: 4),
                  Flexible(
                    child: Text(
                      aircraftModel.isEmpty
                          ? 'Parte delantera'
                          : 'Parte delantera · $aircraftModel',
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
              ),
              const SizedBox(height: 11),
              _ColumnHeaders(seatWidth: seatWidth),
              const SizedBox(height: 11),
              for (var index = 0; index < (capacity + 5) ~/ 6; index++) ...[
                _SeatRow(
                  number: (index + 1).toString().padLeft(2, '0'),
                  capacity: index == (capacity - 1) ~/ 6
                      ? ((capacity - 1) % 6) + 1
                      : 6,
                  occupiedSeats: occupiedSeats,
                  selectedSeat: selectedSeat,
                  onSeatTap: onSeatTap,
                  seatWidth: seatWidth,
                  seatHeight: seatHeight,
                ),
                if (index < (capacity + 5) ~/ 6 - 1) const SizedBox(height: 11),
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
    required this.capacity,
    required this.occupiedSeats,
    required this.selectedSeat,
    required this.onSeatTap,
    required this.seatWidth,
    required this.seatHeight,
  });

  final String number;
  final int capacity;
  final Set<String> occupiedSeats;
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
          if (index >= capacity)
            SizedBox(width: seatWidth, height: seatHeight)
          else
            _SeatTile(
              letter: _seatLetters[index],
              seatId: '$number${_seatLetters[index]}',
              occupied: occupiedSeats.contains('$number${_seatLetters[index]}'),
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
