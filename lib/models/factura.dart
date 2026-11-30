import 'package:cloud_firestore/cloud_firestore.dart';

/// Factura CFDI embebida en el documento de reservación (colección RESERVACIONES,
/// campo `factura`). No existe una colección aparte de facturas.
class Factura {
  const Factura({
    required this.idFactura,
    required this.folio,
    required this.estado,
    required this.total,
    required this.moneda,
    required this.fechaEmision,
    required this.reservaCodigo,
    required this.reservaVuelo,
    required this.reservaRuta,
    required this.reservaFecha,
    required this.receptorNombre,
    required this.receptorRfc,
    required this.receptorRegimen,
    required this.receptorCodigoPostal,
    required this.receptorUsoCfdi,
    required this.receptorEmail,
    this.pdfUrl,
  });

  final String idFactura;
  final String folio;
  final String estado; // 'emitida'
  final double total;
  final String moneda;
  final DateTime fechaEmision;

  // Datos de la reservación asociada (para mostrar sin join).
  final String reservaCodigo;
  final String reservaVuelo;
  final String reservaRuta;
  final String reservaFecha;

  // Datos del receptor (datos fiscales capturados).
  final String receptorNombre;
  final String receptorRfc;
  final String receptorRegimen;
  final String receptorCodigoPostal;
  final String receptorUsoCfdi;
  final String receptorEmail;

  final String? pdfUrl;

  factory Factura.fromMap(Map<String, dynamic> map) {
    return Factura(
      idFactura: map['id_factura'] ?? '',
      folio: map['folio'] ?? '',
      estado: map['estado'] ?? 'emitida',
      total: (map['total'] ?? 0).toDouble(),
      moneda: map['moneda'] ?? 'MXN',
      fechaEmision: _fecha(map['fecha_emision']),
      reservaCodigo: map['reserva_codigo'] ?? '',
      reservaVuelo: map['reserva_vuelo'] ?? '',
      reservaRuta: map['reserva_ruta'] ?? '',
      reservaFecha: map['reserva_fecha'] ?? '',
      receptorNombre: map['receptor_nombre'] ?? '',
      receptorRfc: map['receptor_rfc'] ?? '',
      receptorRegimen: map['receptor_regimen'] ?? '',
      receptorCodigoPostal: map['receptor_codigo_postal'] ?? '',
      receptorUsoCfdi: map['receptor_uso_cfdi'] ?? '',
      receptorEmail: map['receptor_email'] ?? '',
      pdfUrl: map['pdf_url']?.toString(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_factura': idFactura,
      'folio': folio,
      'estado': estado,
      'total': total,
      'moneda': moneda,
      'fecha_emision': fechaEmision,
      'reserva_codigo': reservaCodigo,
      'reserva_vuelo': reservaVuelo,
      'reserva_ruta': reservaRuta,
      'reserva_fecha': reservaFecha,
      'receptor_nombre': receptorNombre,
      'receptor_rfc': receptorRfc,
      'receptor_regimen': receptorRegimen,
      'receptor_codigo_postal': receptorCodigoPostal,
      'receptor_uso_cfdi': receptorUsoCfdi,
      'receptor_email': receptorEmail,
      'pdf_url': pdfUrl,
    };
  }

  static DateTime _fecha(dynamic valor) {
    if (valor is Timestamp) return valor.toDate();
    if (valor is DateTime) return valor;
    if (valor != null) {
      final parsed = DateTime.tryParse(valor.toString());
      if (parsed != null) return parsed;
    }
    return DateTime.now();
  }

  Factura copyWith({
    String? folio,
    String? estado,
    double? total,
    String? moneda,
    DateTime? fechaEmision,
    String? pdfUrl,
  }) {
    return Factura(
      idFactura: idFactura,
      folio: folio ?? this.folio,
      estado: estado ?? this.estado,
      total: total ?? this.total,
      moneda: moneda ?? this.moneda,
      fechaEmision: fechaEmision ?? this.fechaEmision,
      reservaCodigo: reservaCodigo,
      reservaVuelo: reservaVuelo,
      reservaRuta: reservaRuta,
      reservaFecha: reservaFecha,
      receptorNombre: receptorNombre,
      receptorRfc: receptorRfc,
      receptorRegimen: receptorRegimen,
      receptorCodigoPostal: receptorCodigoPostal,
      receptorUsoCfdi: receptorUsoCfdi,
      receptorEmail: receptorEmail,
      pdfUrl: pdfUrl ?? this.pdfUrl,
    );
  }
}
