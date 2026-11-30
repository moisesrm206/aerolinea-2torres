import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

import '../../models/pase_abordar.dart';
import '../../services/pase_abordar_service.dart';
import '../../services/perfil_service.dart'; // ajusta la ruta
import '../../styles/light/light_colors.dart';
import 'check_in_screen.dart';
import 'widgets/flight_flow_widgets.dart';

// Usa los mismos nombres que dejaste en Mi perfil (el real va primero).
const _candPasaporte = [
  'pasaporte', 'numero_pasaporte', 'passport', 'pasaporte.numero',
];
const _candVence = [
  'vencimiento_pasaporte', 'fecha_vencimiento_pasaporte',
  'pasaporte_vencimiento', 'pasaporte.vencimiento', 'vencimiento',
];

Map<String, dynamic> _mapa(dynamic x) =>
    x is Map ? x.cast<String, dynamic>() : <String, dynamic>{};

String _hora(dynamic v) {
  if (v is Timestamp) {
    final d = v.toDate();
    return '${d.hour.toString().padLeft(2, '0')}:'
        '${d.minute.toString().padLeft(2, '0')}';
  }
  return v?.toString() ?? '';
}

String _fecha(dynamic v) {
  DateTime? d;
  if (v is Timestamp) {
    d = v.toDate();
  } else if (v is String) {
    d = DateTime.tryParse(v);
  }
  if (d == null) return v?.toString() ?? '';
  const meses = [
    'ene', 'feb', 'mar', 'abr', 'may', 'jun',
    'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
  ];
  return '${d.day} ${meses[d.month - 1]} ${d.year}';
}

/// Carga los datos reales de la reservación y abre [CheckInScreen].
class CheckInLoader extends StatefulWidget {
  const CheckInLoader({super.key, required this.reservacionId});

  final String reservacionId;

  @override
  State<CheckInLoader> createState() => _CheckInLoaderState();
}

class _CheckInLoaderState extends State<CheckInLoader> {
  late Future<CheckInScreen> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = _cargar();
  }

  void _recargar() {
    setState(() {
      _futuro = _cargar();
    });
  }
  Future<CheckInScreen> _cargar() async {
    final db = FirebaseFirestore.instance;

    final resDoc =
        await db.collection('RESERVACIONES').doc(widget.reservacionId).get();
    final r = resDoc.data();
    if (r == null) throw StateError('No se encontró la reservación.');

    final idVuelo = (r['id_vuelo'] ?? '').toString();
    var v = <String, dynamic>{};
    if (idVuelo.isNotEmpty) {
      v = (await db.collection('VUELOS').doc(idVuelo).get()).data() ?? {};
    }

    // Documento de viaje desde el perfil (si falla, el check-in continúa)
    var documento = 'Sin registrar';
    var vencimiento = '';
    try {
      final p = await PerfilService().cargar();
      final numero = p.resolver(_candPasaporte).valor;
      if (numero != null && numero.toString().isNotEmpty) {
        documento = 'Pasaporte · $numero';
      }
      vencimiento = _fecha(p.resolver(_candVence).valor);
    } catch (e) {
      debugPrint('Check-in: no se pudo leer el perfil: $e');
    }

    final origen = _mapa(v['origen']);
    final destino = _mapa(v['destino']);
    final cOri = (origen['codigo'] ?? '').toString();
    final cDes = (destino['codigo'] ?? '').toString();
    final ciudadOri = (origen['ciudad'] ?? '').toString();
    final ciudadDes = (destino['ciudad'] ?? '').toString();
    final ruta = (cOri.isNotEmpty && cDes.isNotEmpty)
        ? '$cOri → $cDes'
        : (r['ruta'] ?? '').toString();

    var duracion =
        num.tryParse((v['duracion_min'] ?? '').toString())?.toInt() ?? 0;
    if (duracion <= 0) {
      final salida = v['fecha_salida'];
      final llegada = v['fecha_llegada'];
      if (salida is Timestamp && llegada is Timestamp) {
        duracion = llegada.toDate().difference(salida.toDate()).inMinutes;
      }
    }
    final duracionTxt = duracion <= 0
        ? '2 h 15 min'
        : '${duracion ~/ 60} h ${duracion % 60} min';

    final asiento = (r['asiento'] ?? '').toString();

    // Pase ya emitido (si el check-in se hizo antes)
    PaseAbordar? pase;
    try {
      pase = await PaseAbordarService().obtenerPorReservacion(
        widget.reservacionId,
      );
    } catch (e) {
      debugPrint('Check-in: no se pudo leer el pase de abordar: $e');
    }

    // Regla propia (cámbiala si el escritorio define otra): por fila.
    final fila = int.tryParse(asiento.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    final grupo = fila == 0
        ? ''
        : fila <= 10
            ? 'Grupo 1'
            : fila <= 20
                ? 'Grupo 2'
                : 'Grupo 3';

    return CheckInScreen(
      reservacionId: widget.reservacionId,
      idVuelo: idVuelo,
      passenger: (r['pasajero_nombre'] ?? '').toString(),
      document: documento,
      expiration: vencimiento.isEmpty ? '—' : vencimiento,
      seat: asiento,
      flightNumber:
          (v['numero_vuelo'] ?? r['vuelo_numero'] ?? '').toString(),
      route: ruta,
      date: _fecha(v['fecha_salida'] ?? r['fecha_vuelo']),
      departureTime: _hora(v['fecha_salida']),
      arrivalTime: _hora(v['fecha_llegada']),
      terminal: (v['terminal'] ?? '').toString(),
      gate: (v['puerta'] ?? '').toString(),
      boardingTime: _hora(v['hora_abordaje']),
      gateCloses: _hora(v['cierre_puerta']),
      reservationCode: (r['codigo_reserva'] ?? '').toString(),
      group: grupo,
      paseExistente: pase,
      originCode: cOri.isEmpty ? 'MEX' : cOri,
      originCity: ciudadOri.isEmpty ? 'Ciudad de México' : ciudadOri,
      destinationCode: cDes.isEmpty ? 'CUN' : cDes,
      destinationCity: ciudadDes.isEmpty ? 'Cancún' : ciudadDes,
      duration: duracionTxt,
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<CheckInScreen>(
      future: _futuro,
      builder: (context, snap) {
        if (snap.hasData) return snap.data!;
        return Scaffold(
          backgroundColor: LightColors.background,
          body: SafeArea(
            child: Center(
              child: snap.hasError
                  ? Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            'No se pudo cargar tu check-in.',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 16),
                          PrimaryActionButton(
                            label: 'Reintentar',
                            onPressed: _recargar,
                          ),
                          const SizedBox(height: 10),
                          PrimaryActionButton(
                            label: 'Volver',
                            background: LightColors.surface,
                            foreground: LightColors.text,
                            onPressed: () => Navigator.pop(context),
                          ),
                        ],
                      ),
                    )
                  : const CircularProgressIndicator(),
            ),
          ),
        );
      },
    );
  }
}