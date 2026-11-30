import 'package:cloud_firestore/cloud_firestore.dart';

enum TipoPasajero {
  adulto,
  nino,
  bebe;

  String get etiqueta {
    switch (this) {
      case TipoPasajero.adulto:
        return 'Adulto';
      case TipoPasajero.nino:
        return 'Niño';
      case TipoPasajero.bebe:
        return 'Bebé';
    }
  }

  String get valor {
    switch (this) {
      case TipoPasajero.adulto:
        return 'adulto';
      case TipoPasajero.nino:
        return 'niño';
      case TipoPasajero.bebe:
        return 'bebé';
    }
  }

  static TipoPasajero fromValue(Object? value) {
    switch (value?.toString().trim().toLowerCase()) {
      case 'adulto':
        return TipoPasajero.adulto;
      case 'niño':
      case 'nino':
        return TipoPasajero.nino;
      case 'bebé':
      case 'bebe':
        return TipoPasajero.bebe;
      default:
        throw FormatException('Tipo de pasajero inválido: $value');
    }
  }
}

/// Datos de un pasajero embebidos en una reservación.
class PasajeroReservacion {
  final String nombreCompleto;
  final DateTime fechaNacimiento;
  final String documentoPasaporte;
  final TipoPasajero tipoPasajero;
  final String asiento;

  const PasajeroReservacion({
    required this.nombreCompleto,
    required this.fechaNacimiento,
    required this.documentoPasaporte,
    required this.tipoPasajero,
    required this.asiento,
  });

  factory PasajeroReservacion.fromMap(Map<String, dynamic> map) {
    return PasajeroReservacion(
      nombreCompleto: _requiredString(map, 'nombre_completo'),
      fechaNacimiento: _parseFecha(map['fecha_nacimiento']),
      documentoPasaporte: _requiredString(map, 'documento_pasaporte'),
      tipoPasajero: TipoPasajero.fromValue(map['tipo_pasajero']),
      asiento: _requiredString(map, 'asiento'),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'nombre_completo': nombreCompleto,
      'fecha_nacimiento': fechaNacimiento,
      'documento_pasaporte': documentoPasaporte,
      'tipo_pasajero': tipoPasajero.valor,
      'asiento': asiento,
    };
  }

  PasajeroReservacion copyWith({String? asiento}) {
    return PasajeroReservacion(
      nombreCompleto: nombreCompleto,
      fechaNacimiento: fechaNacimiento,
      documentoPasaporte: documentoPasaporte,
      tipoPasajero: tipoPasajero,
      asiento: asiento ?? this.asiento,
    );
  }

  static String _requiredString(Map<String, dynamic> map, String key) {
    final value = map[key];
    if (value is String && value.trim().isNotEmpty) return value;
    throw FormatException(
      'El campo "$key" del pasajero está vacío o no es válido.',
    );
  }

  static DateTime _parseFecha(Object? value) {
    if (value is DateTime) return value;
    if (value is Timestamp) return value.toDate();
    if (value is String) {
      final parsed = DateTime.tryParse(value);
      if (parsed != null) return parsed;
    }
    throw FormatException(
      'La fecha de nacimiento del pasajero está ausente o no es válida.',
    );
  }
}
