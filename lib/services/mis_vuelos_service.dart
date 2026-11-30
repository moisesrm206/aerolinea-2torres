import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

import '../models/pase_abordar.dart';

/// Una reservación del usuario junto con los datos de su vuelo.
class Viaje {
  const Viaje({
    required this.idReservacion,
    required this.codigo,
    required this.pasajero,
    required this.asiento,
    required this.estado,
    required this.total,
    required this.idVuelo,
    required this.numeroVuelo,
    required this.origenCodigo,
    required this.origenCiudad,
    required this.destinoCodigo,
    required this.destinoCiudad,
    required this.salida,
    required this.horaSalida,
    required this.horaLlegada,
    required this.duracionMin,
    required this.puerta,
    required this.terminal,
    required this.horaAbordaje,
    required this.cierrePuerta,
    this.pase,
  });

  final String idReservacion, codigo, pasajero, asiento, estado;
  final String idVuelo, numeroVuelo;
  final String origenCodigo, origenCiudad, destinoCodigo, destinoCiudad;
  final String horaSalida, horaLlegada;
  final String puerta, terminal, horaAbordaje, cierrePuerta;
  final DateTime? salida;
  final int duracionMin;
  final double total;

  /// Pase de abordar emitido para esta reservación (null si aún no hay
  /// check-in).
  final PaseAbordar? pase;

  bool get cancelado => estado.toLowerCase().contains('cancel');
  bool get confirmado => estado.toLowerCase().contains('confirm');

  bool get proximo =>
      !cancelado && (salida == null || !salida!.isBefore(DateTime.now()));
  bool get realizado => !cancelado && !proximo;

  /// Regla propia por fila de asiento (la misma que usa el check-in).
  String get grupo {
    final fila = int.tryParse(asiento.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    if (fila == 0) return '';
    if (fila <= 10) return 'Grupo 1';
    if (fila <= 20) return 'Grupo 2';
    return 'Grupo 3';
  }
}

Map<String, dynamic> _mapa(dynamic x) =>
    x is Map ? x.cast<String, dynamic>() : <String, dynamic>{};

DateTime? _fecha(dynamic v) {
  if (v is Timestamp) return v.toDate();
  if (v is String && v.trim().isNotEmpty) return DateTime.tryParse(v.trim());
  return null;
}

String _hhmm(DateTime d) =>
    '${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}';

String _horaTxt(dynamic v) {
  if (v is Timestamp) return _hhmm(v.toDate());
  return v?.toString().trim() ?? '';
}

class MisVuelosService {
  final _db = FirebaseFirestore.instance;

  Future<List<Viaje>> cargar() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw StateError('No hay una sesión iniciada.');

    // Sin orderBy para no exigir un índice; se ordena en la pantalla.
    final res = await _db
        .collection('RESERVACIONES')
        .where('id_usuario', isEqualTo: uid)
        .get();
    debugPrint('Mis vuelos: ${res.docs.length} reservaciones para $uid');

    final ids = res.docs
        .map((d) => (d.data()['id_vuelo'] ?? '').toString())
        .where((s) => s.isNotEmpty)
        .toSet();

    final vuelos = <String, Map<String, dynamic>>{};
    await Future.wait(ids.map((id) async {
      final s = await _db.collection('VUELOS').doc(id).get();
      if (s.exists) vuelos[id] = s.data() ?? <String, dynamic>{};
    }));

    // Pases de abordar ya emitidos (check-in realizado).
    final pases = <String, PaseAbordar>{};
    await Future.wait(res.docs.map((d) async {
      try {
        final snapshot = await _db
            .collection('PASES_ABORDAR')
            .where('id_reservacion', isEqualTo: d.id)
            .limit(1)
            .get();
        if (snapshot.docs.isNotEmpty) {
          pases[d.id] = PaseAbordar.fromMap(snapshot.docs.first.data());
        }
      } catch (e) {
        debugPrint('Mis vuelos: no se pudo leer el pase de ${d.id}: $e');
      }
    }));

    return res.docs.map((d) {
      final r = d.data();
      final idVuelo = (r['id_vuelo'] ?? '').toString();
      return _armar(
        d.id,
        r,
        vuelos[idVuelo] ?? const <String, dynamic>{},
        pases[d.id],
      );
    }).toList();
  }

  Viaje _armar(
    String id,
    Map<String, dynamic> r,
    Map<String, dynamic> v,
    PaseAbordar? pase,
  ) {
    final origen = _mapa(v['origen']);
    final destino = _mapa(v['destino']);

    final ruta = (r['ruta'] ?? '')
        .toString()
        .split('→')
        .map((s) => s.trim())
        .toList();
    final horario = (r['horario'] ?? '')
        .toString()
        .split('→')
        .map((s) => s.trim())
        .toList();

    final salidaVuelo = _fecha(v['fecha_salida']);
    final llegadaVuelo = _fecha(v['fecha_llegada']);
    final salida = salidaVuelo ?? _fecha(r['fecha_vuelo']);

    var duracion =
        num.tryParse((v['duracion_min'] ?? '').toString())?.toInt() ?? 0;
    if (duracion <= 0 && salidaVuelo != null && llegadaVuelo != null) {
      duracion = llegadaVuelo.difference(salidaVuelo).inMinutes;
    }

    var abordaje = _horaTxt(v['hora_abordaje']);
    if (abordaje.isEmpty && salidaVuelo != null) {
      abordaje = _hhmm(salidaVuelo.subtract(const Duration(minutes: 40)));
    }
    var cierre = _horaTxt(v['cierre_puerta']);
    if (cierre.isEmpty && salidaVuelo != null) {
      cierre = _hhmm(salidaVuelo.subtract(const Duration(minutes: 20)));
    }

    var codigo = (r['codigo_reserva'] ?? '').toString();
    if (codigo.isEmpty) {
      codigo = id.substring(0, id.length < 8 ? id.length : 8).toUpperCase();
    }

    final origenCodigo = (origen['codigo'] ?? '').toString();
    final destinoCodigo = (destino['codigo'] ?? '').toString();

    return Viaje(
      idReservacion: id,
      codigo: codigo,
      pasajero: (r['pasajero_nombre'] ?? 'Pasajero').toString(),
      asiento: (r['asiento'] ?? '').toString(),
      estado: (r['estado'] ?? '').toString(),
      total: num.tryParse((r['total_pagado'] ?? '').toString())?.toDouble() ??
          0.0,
      idVuelo: (r['id_vuelo'] ?? '').toString(),
      numeroVuelo: (v['numero_vuelo'] ?? r['vuelo_numero'] ?? '').toString(),
      origenCodigo: origenCodigo.isNotEmpty
          ? origenCodigo
          : (ruta.isNotEmpty ? ruta.first : ''),
      origenCiudad: (origen['ciudad'] ?? '').toString(),
      destinoCodigo: destinoCodigo.isNotEmpty
          ? destinoCodigo
          : (ruta.length > 1 ? ruta[1] : ''),
      destinoCiudad: (destino['ciudad'] ?? '').toString(),
      salida: salida,
      horaSalida: salidaVuelo != null
          ? _hhmm(salidaVuelo)
          : (horario.isNotEmpty ? horario.first : ''),
      horaLlegada: llegadaVuelo != null
          ? _hhmm(llegadaVuelo)
          : (horario.length > 1 ? horario[1] : ''),
      duracionMin: duracion,
      puerta: (v['puerta'] ?? '').toString(),
      terminal: (v['terminal'] ?? '').toString(),
      horaAbordaje: abordaje,
      cierrePuerta: cierre,
      pase: pase,
    );
  }
}
