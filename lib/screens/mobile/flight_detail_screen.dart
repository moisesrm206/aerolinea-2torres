import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_cliente_controller.dart';
import '../../models/pasajero_reservacion.dart';
import '../../models/vuelo.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'passenger_details_screen.dart';
import 'seat_selection_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Detalle del vuelo y resumen de la tarifa antes de elegir asiento.
class FlightDetailScreen extends StatefulWidget {
  const FlightDetailScreen({
    super.key,
    this.vuelo,
    this.adultos = 1,
    this.ninos = 0,
    this.bebes = 0,
  });

  final Vuelo? vuelo;
  final int adultos;
  final int ninos;
  final int bebes;

  @override
  State<FlightDetailScreen> createState() => _FlightDetailScreenState();
}

class _FlightDetailScreenState extends State<FlightDetailScreen> {
  String? _tarifaSeleccionada;

  Map<String, double> get _tarifas {
    final resultado = <String, double>{};
    for (final entry in (widget.vuelo?.tarifas ?? {}).entries) {
      final value = entry.value;
      final amount = value is num
          ? value.toDouble()
          : double.tryParse('$value');
      if (amount != null && amount.isFinite && amount >= 0) {
        resultado[entry.key] = amount;
      }
    }
    return resultado;
  }

  int get _cantidadPasajeros => widget.adultos + widget.ninos + widget.bebes;

  @override
  void initState() {
    super.initState();
    final tarifas = _tarifas;
    if (tarifas.isNotEmpty) {
      _tarifaSeleccionada = tarifas.keys.first;
    }
  }

  @override
  Widget build(BuildContext context) {
    final vuelo = widget.vuelo;
    if (vuelo == null) {
      return FlowScaffold(
        title: 'Tu vuelo, en detalle',
        subtitle: 'Revisa tu viaje antes de continuar',
        onBack: () => Navigator.pop(context),
        children: const [
          BorderCard(
            child: Text(
              'No se seleccionó un vuelo desde la búsqueda.',
              style: TextStyle(color: LightColors.text),
            ),
          ),
        ],
      );
    }

    final tarifas = _tarifas;
    final tarifa = _tarifaSeleccionada;
    final precioPorPasajero = tarifa == null ? null : tarifas[tarifa];
    final total = precioPorPasajero == null
        ? null
        : precioPorPasajero * _cantidadPasajeros;
    final codigoOrigen = _campo(vuelo.origen, ['codigo', 'codigo_iata']);
    final codigoDestino = _campo(vuelo.destino, ['codigo', 'codigo_iata']);

    return FlowScaffold(
      title: 'Tu vuelo, en detalle',
      subtitle: 'Revisa tu viaje antes de continuar',
      onBack: () => Navigator.pop(context),
      children: [
        const BookingProgress(active: 0),
        const SizedBox(height: 20),
        FlightSummaryCard(
          date: _formatearFecha(vuelo.fechaSalida),
          flightNumber: vuelo.numeroVuelo,
          departure: _formatearHora(vuelo.fechaSalida),
          arrival: _formatearHora(vuelo.fechaLlegada),
          originCode: codigoOrigen,
          destinationCode: codigoDestino,
          originCity: _campo(vuelo.origen, [
            'ciudad',
            'nombre',
          ], fallback: codigoOrigen),
          destinationCity: _campo(vuelo.destino, [
            'ciudad',
            'nombre',
          ], fallback: codigoDestino),
          duration: _formatearDuracion(vuelo.duracionMin),
          footerLeft:
              '${_etiquetaTarifa(tarifa ?? '')} · $_cantidadPasajeros '
              '${_cantidadPasajeros == 1 ? 'pasajero' : 'pasajeros'}',
          footerRight: 'Aeronave ${vuelo.idAeronave}',
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Selecciona tu tarifa',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 12),
              if (tarifas.isEmpty)
                const Text(
                  'Este vuelo no tiene tarifas válidas disponibles.',
                  style: TextStyle(color: LightColors.muted, fontSize: 13),
                )
              else
                DropdownButtonFormField<String>(
                  initialValue: tarifas.containsKey(tarifa)
                      ? tarifa
                      : tarifas.keys.first,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 10,
                    ),
                  ),
                  items: [
                    for (final entry in tarifas.entries)
                      DropdownMenuItem(
                        value: entry.key,
                        child: Text(
                          '${_etiquetaTarifa(entry.key)} · ${_formatearPrecio(entry.value)} MXN',
                        ),
                      ),
                  ],
                  onChanged: (value) =>
                      setState(() => _tarifaSeleccionada = value),
                ),
              const SizedBox(height: 16),
              const _BenefitRow(
                icon: 'baggage_claim',
                label: 'Consulta las condiciones de equipaje del vuelo.',
              ),
              const SizedBox(height: 16),
              const _BenefitRow(
                icon: 'luggage',
                label: 'Los cambios pueden aplicar diferencia de tarifa.',
              ),
              const SizedBox(height: 16),
              const _BenefitRow(
                icon: 'refresh_cw',
                label: 'Los importes mostrados incluyen impuestos.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        BorderCard(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              const FigmaAsset('user_round', size: 22),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '$_cantidadPasajeros '
                      '${_cantidadPasajeros == 1 ? 'pasajero' : 'pasajeros'}',
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        height: 1.28,
                      ),
                    ),
                    const SizedBox(height: 3),
                    const Text(
                      'Los datos se solicitarán en el siguiente paso',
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
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Resumen de precio',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 16),
              PriceRow(
                'Tarifa por pasajero · impuestos incluidos',
                precioPorPasajero == null
                    ? 'No disponible'
                    : '${_formatearPrecio(precioPorPasajero)} MXN',
                labelSize: 13,
                valueSize: 14,
              ),
              const SizedBox(height: 16),
              PriceRow(
                'Pasajeros',
                '$_cantidadPasajeros',
                labelSize: 14,
                valueSize: 14,
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: LightColors.navBorder),
              const SizedBox(height: 16),
              PriceRow(
                'Total · MXN',
                total == null
                    ? 'No disponible'
                    : '${_formatearPrecio(total)} MXN',
                labelSize: 14,
                valueSize: 18,
                bold: true,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        if (tarifas.isNotEmpty && _cantidadPasajeros > 0)
          PrimaryActionButton(
            label: 'Continuar',
            icon: 'arrow_right',
            onPressed: () => _continuar(vuelo, tarifa!, total!),
          ),
        if (_cantidadPasajeros <= 0)
          const BorderCard(
            child: Text(
              'Selecciona al menos un pasajero para continuar.',
              style: TextStyle(color: LightColors.muted),
            ),
          ),
        const SizedBox(height: 10),
        const Text(
          'El precio incluye todos los impuestos. Sin cargos ocultos.',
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

  Future<void> _continuar(Vuelo vuelo, String tarifa, double total) async {
    final controller = context.read<HomeClienteController>();
    final usuario = controller.usuario;
    if (usuario == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Inicia sesión para continuar.')),
      );
      return;
    }

    final pasajeros = await Navigator.push<List<PasajeroReservacion>>(
      context,
      MaterialPageRoute(
        builder: (_) => PassengerDetailsScreen(
          adultos: widget.adultos,
          ninos: widget.ninos,
          bebes: widget.bebes,
          fechaSalida: vuelo.fechaSalida,
          usuarioTitular: usuario,
        ),
      ),
    );
    if (!mounted || pasajeros == null) return;

    await Navigator.push<void>(
      context,
      MaterialPageRoute(
        builder: (_) => SeatSelectionScreen(
          vuelo: vuelo,
          pasajeros: pasajeros,
          fareName: tarifa,
          totalAmount: total,
          flightNumber: vuelo.numeroVuelo,
          route:
              '${_campo(vuelo.origen, ['codigo', 'codigo_iata'])} → ${_campo(vuelo.destino, ['codigo', 'codigo_iata'])}',
          date: _formatearFecha(vuelo.fechaSalida),
          passenger: pasajeros.first.nombreCompleto,
        ),
      ),
    );
  }

  String _campo(
    Map<String, dynamic> data,
    List<String> keys, {
    String fallback = '',
  }) {
    for (final key in keys) {
      final value = data[key]?.toString().trim();
      if (value != null && value.isNotEmpty) return value;
    }
    return fallback;
  }

  String _etiquetaTarifa(String key) {
    final palabras = key.replaceAll('_', ' ').split(' ');
    return palabras
        .where((word) => word.isNotEmpty)
        .map((word) => '${word[0].toUpperCase()}${word.substring(1)}')
        .join(' ');
  }

  String _formatearFecha(DateTime fecha) {
    const meses = [
      'ENE',
      'FEB',
      'MAR',
      'ABR',
      'MAY',
      'JUN',
      'JUL',
      'AGO',
      'SEP',
      'OCT',
      'NOV',
      'DIC',
    ];
    const dias = ['LUN', 'MAR', 'MIÉ', 'JUE', 'VIE', 'SÁB', 'DOM'];
    final diaSemana = dias[fecha.weekday - 1];
    return '$diaSemana, ${fecha.day} ${meses[fecha.month - 1]} ${fecha.year}';
  }

  String _formatearHora(DateTime fecha) {
    final hora = fecha.hour.toString().padLeft(2, '0');
    final minuto = fecha.minute.toString().padLeft(2, '0');
    return '$hora:$minuto';
  }

  String _formatearDuracion(int minutos) {
    if (minutos <= 0) return 'Duración no disponible';
    final horas = minutos ~/ 60;
    final resto = minutos % 60;
    return horas == 0 ? '$resto min' : '$horas h $resto min';
  }

  String _formatearPrecio(double precio) {
    final decimals = precio == precio.roundToDouble() ? 0 : 2;
    return precio.toStringAsFixed(decimals);
  }
}

class _BenefitRow extends StatelessWidget {
  const _BenefitRow({required this.icon, required this.label});

  final String icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        FigmaAsset(icon, size: 18),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 13,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}
