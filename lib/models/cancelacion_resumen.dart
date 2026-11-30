/// Resumen de la cancelación de una reservación.
///
/// Se usa tanto para la vista previa (antes de cancelar) como para el detalle
/// de una reserva ya cancelada. Los importes ya vienen calculados en pesos.
class CancelacionResumen {
  const CancelacionResumen({
    required this.idReservacion,
    required this.codigo,
    required this.destino,
    required this.numeroVuelo,
    required this.fecha,
    required this.itinerario,
    required this.pasajero,
    required this.tarifa,
    required this.importePagado,
    required this.penalizacion,
    required this.montoReembolso,
    required this.metodoPago,
    this.origenCodigo = '',
    this.origenCiudad = '',
    this.destinoCodigo = '',
    this.destinoCiudad = '',
    this.horaSalida = '',
    this.horaLlegada = '',
    this.duracionMin = 0,
    this.salida,
    this.comprobante = '',
    this.fechaCancelacion,
    this.cancelada = false,
  });

  final String idReservacion;
  final String codigo;
  final String destino;
  final String numeroVuelo;
  final String fecha;
  final String itinerario;
  final String pasajero;
  final String tarifa;
  final String metodoPago;

  final String origenCodigo;
  final String origenCiudad;
  final String destinoCodigo;
  final String destinoCiudad;
  final String horaSalida;
  final String horaLlegada;
  final int duracionMin;

  final double importePagado;
  final double penalizacion;
  final double montoReembolso;

  /// Fecha y hora de salida del vuelo (para validar si ya despegó).
  final DateTime? salida;

  /// Folio del comprobante de cancelación (vacío en la vista previa).
  final String comprobante;

  /// Fecha en que se procesó la cancelación (null en la vista previa).
  final DateTime? fechaCancelacion;

  /// `true` si la reservación ya está cancelada.
  final bool cancelada;

  CancelacionResumen copyWith({
    String? comprobante,
    DateTime? fechaCancelacion,
    bool? cancelada,
  }) {
    return CancelacionResumen(
      idReservacion: idReservacion,
      codigo: codigo,
      destino: destino,
      numeroVuelo: numeroVuelo,
      fecha: fecha,
      itinerario: itinerario,
      pasajero: pasajero,
      tarifa: tarifa,
      importePagado: importePagado,
      penalizacion: penalizacion,
      montoReembolso: montoReembolso,
      metodoPago: metodoPago,
      origenCodigo: origenCodigo,
      origenCiudad: origenCiudad,
      destinoCodigo: destinoCodigo,
      destinoCiudad: destinoCiudad,
      horaSalida: horaSalida,
      horaLlegada: horaLlegada,
      duracionMin: duracionMin,
      salida: salida,
      comprobante: comprobante ?? this.comprobante,
      fechaCancelacion: fechaCancelacion ?? this.fechaCancelacion,
      cancelada: cancelada ?? this.cancelada,
    );
  }
}
