import 'pasajero_reservacion.dart';

class Reservacion {
  final String idReservacion;
  final String codigoReserva;
  final String idUsuario;
  final String idVuelo;
  final String pasajeroNombre;
  final String asiento;
  final String zonaAsiento;
  final String tarifaSeleccionada;
  final double totalPagado;
  final double totalReserva;
  final String metodoPago;
  final DateTime fechaReserva;
  final bool correoEnviado;
  final Map<String, dynamic> cancelacion;
  final Map<String, dynamic> factura;
  final List<PasajeroReservacion> pasajeros;
  final String estado;

  Reservacion({
    required this.idReservacion,
    required this.codigoReserva,
    required this.idUsuario,
    required this.idVuelo,
    required this.pasajeroNombre,
    required this.asiento,
    required this.zonaAsiento,
    required this.tarifaSeleccionada,
    required this.totalPagado,
    this.totalReserva = 0,
    required this.metodoPago,
    required this.fechaReserva,
    required this.correoEnviado,
    required this.cancelacion,
    this.factura = const {},
    this.pasajeros = const [],
    this.estado = '',
  });

  /// `true` si la reservación ya tiene una factura emitida embebida.
  bool get facturaEmitida => factura.isNotEmpty;

  factory Reservacion.fromMap(Map<String, dynamic> map) {
    final rawPasajeros = map['pasajeros'];
    final pasajeros = rawPasajeros is List
        ? rawPasajeros.map((item) {
            if (item is! Map) {
              throw const FormatException(
                'Los datos de un pasajero de la reservación no son válidos.',
              );
            }
            return PasajeroReservacion.fromMap(Map<String, dynamic>.from(item));
          }).toList()
        : <PasajeroReservacion>[];

    return Reservacion(
      idReservacion: map['id_reservacion'] ?? '',
      codigoReserva: map['codigo_reserva'] ?? '',
      idUsuario: map['id_usuario'] ?? '',
      idVuelo: map['id_vuelo'] ?? '',
      pasajeroNombre: map['pasajero_nombre'] ?? '',
      asiento: map['asiento'] ?? '',
      zonaAsiento: map['zona_asiento'] ?? '',
      tarifaSeleccionada: map['tarifa_seleccionada'] ?? '',
      totalPagado: (map['total_pagado'] ?? 0).toDouble(),
      totalReserva: (map['total_reserva'] ?? 0).toDouble(),
      metodoPago: map['metodo'] ?? '',
      fechaReserva: map['fecha_reserva'] is DateTime
          ? map['fecha_reserva']
          : DateTime.tryParse(map['fecha_reserva']?.toString() ?? '') ??
                DateTime.now(),
      correoEnviado: map['correo_enviado'] ?? false,
      cancelacion: Map<String, dynamic>.from(map['cancelacion'] ?? {}),
      factura: Map<String, dynamic>.from(map['factura'] ?? {}),
      pasajeros: pasajeros,
      estado: map['estado']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_reservacion': idReservacion,
      'codigo_reserva': codigoReserva,
      'id_usuario': idUsuario,
      'id_vuelo': idVuelo,
      'pasajero_nombre': pasajeroNombre,
      'asiento': asiento,
      'zona_asiento': zonaAsiento,
      'tarifa_seleccionada': tarifaSeleccionada,
      'total_pagado': totalPagado,
      'total_reserva': totalReserva,
      'metodo': metodoPago,
      'fecha_reserva': fechaReserva,
      'correo_enviado': correoEnviado,
      'cancelacion': cancelacion,
      'factura': factura,
      'pasajeros': pasajeros.map((pasajero) => pasajero.toMap()).toList(),
      'estado': estado,
    };
  }

  Reservacion copyWith({
    String? idReservacion,
    String? codigoReserva,
    String? idUsuario,
    String? idVuelo,
    String? pasajeroNombre,
    String? asiento,
    String? zonaAsiento,
    String? tarifaSeleccionada,
    double? totalPagado,
    double? totalReserva,
    String? metodoPago,
    DateTime? fechaReserva,
    bool? correoEnviado,
    Map<String, dynamic>? cancelacion,
    Map<String, dynamic>? factura,
    List<PasajeroReservacion>? pasajeros,
    String? estado,
  }) {
    return Reservacion(
      idReservacion: idReservacion ?? this.idReservacion,
      codigoReserva: codigoReserva ?? this.codigoReserva,
      idUsuario: idUsuario ?? this.idUsuario,
      idVuelo: idVuelo ?? this.idVuelo,
      pasajeroNombre: pasajeroNombre ?? this.pasajeroNombre,
      asiento: asiento ?? this.asiento,
      zonaAsiento: zonaAsiento ?? this.zonaAsiento,
      tarifaSeleccionada: tarifaSeleccionada ?? this.tarifaSeleccionada,
      totalPagado: totalPagado ?? this.totalPagado,
      totalReserva: totalReserva ?? this.totalReserva,
      metodoPago: metodoPago ?? this.metodoPago,
      fechaReserva: fechaReserva ?? this.fechaReserva,
      correoEnviado: correoEnviado ?? this.correoEnviado,
      cancelacion: cancelacion ?? this.cancelacion,
      factura: factura ?? this.factura,
      pasajeros: pasajeros ?? this.pasajeros,
      estado: estado ?? this.estado,
    );
  }
}
