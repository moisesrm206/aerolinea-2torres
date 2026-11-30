import 'package:cloud_firestore/cloud_firestore.dart';

class PaseAbordar {
  final String idPase;
  final String idReservacion;
  final String grupoAbordaje;
  final String codigoQr;
  final String estadoCheckin;
  final DateTime fechaEmision;

  PaseAbordar({
    required this.idPase,
    required this.idReservacion,
    required this.grupoAbordaje,
    required this.codigoQr,
    required this.estadoCheckin,
    required this.fechaEmision,
  });

  factory PaseAbordar.fromMap(Map<String, dynamic> map) {
    return PaseAbordar(
      idPase: map['id_pase'] ?? '',
      idReservacion: map['id_reservacion'] ?? '',
      grupoAbordaje: map['grupo_abordaje'] ?? '',
      codigoQr: map['codigo_qr'] ?? '',
      estadoCheckin: map['estado_checkin'] ?? '',
      fechaEmision: _fecha(map['fecha_emision']),
    );
  }

  static DateTime _fecha(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    if (value != null) {
      final parsed = DateTime.tryParse(value.toString());
      if (parsed != null) return parsed;
    }
    return DateTime.now();
  }

  Map<String, dynamic> toMap() {
    return {
      'id_pase': idPase,
      'id_reservacion': idReservacion,
      'grupo_abordaje': grupoAbordaje,
      'codigo_qr': codigoQr,
      'estado_checkin': estadoCheckin,
      'fecha_emision': fechaEmision,
    };
  }
}
