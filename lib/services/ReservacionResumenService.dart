import 'package:aerolinea/models/ReservacionResumen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ReservacionResumenService {
  Future<ReservacionResumen> cargar(String idReservacion) async {
    final doc = await FirebaseFirestore.instance
        .collection('RESERVACIONES')
        .doc(idReservacion)
        .get();
    final m = doc.data();
    if (m == null) {
      throw StateError('No se encontró la reservación $idReservacion.');
    }

    var base = _numero(m, ['tarifa_base']);
    final impuestos = _numero(m, ['impuestos']);
    // total_reserva tiene el importe real antes de pagar; total_pagado es 0
    // hasta que se confirma el pago, por eso se consulta primero.
    var total = _numero(m, ['total_reserva', 'total_pagado', 'total']);
    if (total == 0 && base > 0) total = base + impuestos;
    if (base == 0 && total > 0) base = total - impuestos;

    return ReservacionResumen(
      id: doc.id,
      codigo: _texto(
        m,
        ['codigo_reserva'],
        doc.id
            .substring(0, doc.id.length < 8 ? doc.id.length : 8)
            .toUpperCase(),
      ),
      pasajero: _texto(m, ['pasajero_nombre'], 'Pasajero'),
      vueloNumero: _texto(m, ['vuelo_numero']),
      ruta: _texto(m, ['ruta']),
      fecha: _fechaTexto(m['fecha_vuelo']),
      asiento: _texto(m, ['asiento']),
      base: base,
      impuestos: impuestos,
      total: total,
      estadoPago: _texto(m, ['estado_pago']),
    );
  }
}

String _texto(
  Map<String, dynamic> m,
  List<String> claves, [
  String defecto = '',
]) {
  for (final c in claves) {
    final v = m[c];
    if (v != null && v.toString().trim().isNotEmpty) return v.toString().trim();
  }
  return defecto;
}

double _numero(Map<String, dynamic> m, List<String> claves) {
  for (final c in claves) {
    final v = m[c];
    if (v is num) return v.toDouble();
    if (v is String) {
      final p = double.tryParse(v.replaceAll(RegExp(r'[^0-9.]'), ''));
      if (p != null) return p;
    }
  }
  return 0;
}

String _fechaTexto(dynamic v) {
  DateTime? d;
  if (v is Timestamp) {
    d = v.toDate();
  } else if (v is String) {
    d = DateTime.tryParse(v);
  }
  if (d == null) return v?.toString() ?? '';
  const meses = [
    'ene',
    'feb',
    'mar',
    'abr',
    'may',
    'jun',
    'jul',
    'ago',
    'sep',
    'oct',
    'nov',
    'dic',
  ];
  return '${d.day} ${meses[d.month - 1]} ${d.year}';
}
