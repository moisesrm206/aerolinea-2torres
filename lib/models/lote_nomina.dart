/// Modelo de lote de nómina: conjunto de nóminas listas para pagar en un periodo.
/// Se usa en la vista "Revisión y lote de nómina".
class LoteNomina {
  final String idLote;
  final String periodo;
  final DateTime fechaInicio;
  final DateTime fechaFin;
  final DateTime fechaPagoPrevista;
  final int totalEmpleados;
  final int pendientesPago;
  final int pagadas;
  final int enRevision;
  final double percepcionesTotales;
  final double deduccionesTotales;
  final double netoTotal;
  final double importeLote;
  final String estado; // 'borrador', 'listo', 'pagado'

  LoteNomina({
    required this.idLote,
    required this.periodo,
    required this.fechaInicio,
    required this.fechaFin,
    required this.fechaPagoPrevista,
    required this.totalEmpleados,
    required this.pendientesPago,
    required this.pagadas,
    required this.enRevision,
    required this.percepcionesTotales,
    required this.deduccionesTotales,
    required this.netoTotal,
    required this.importeLote,
    this.estado = 'borrador',
  });

  factory LoteNomina.fromMap(Map<String, dynamic> map) {
    return LoteNomina(
      idLote: map['id_lote'] ?? '',
      periodo: map['periodo'] ?? '',
      fechaInicio: _fecha(map['fecha_inicio']),
      fechaFin: _fecha(map['fecha_fin']),
      fechaPagoPrevista: _fecha(map['fecha_pago_prevista']),
      totalEmpleados: map['total_empleados'] ?? 0,
      pendientesPago: map['pendientes_pago'] ?? 0,
      pagadas: map['pagadas'] ?? 0,
      enRevision: map['en_revision'] ?? 0,
      percepcionesTotales: (map['percepciones_totales'] ?? 0).toDouble(),
      deduccionesTotales: (map['deducciones_totales'] ?? 0).toDouble(),
      netoTotal: (map['neto_total'] ?? 0).toDouble(),
      importeLote: (map['importe_lote'] ?? 0).toDouble(),
      estado: map['estado'] ?? 'borrador',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_lote': idLote,
      'periodo': periodo,
      'fecha_inicio': fechaInicio,
      'fecha_fin': fechaFin,
      'fecha_pago_prevista': fechaPagoPrevista,
      'total_empleados': totalEmpleados,
      'pendientes_pago': pendientesPago,
      'pagadas': pagadas,
      'en_revision': enRevision,
      'percepciones_totales': percepcionesTotales,
      'deducciones_totales': deduccionesTotales,
      'neto_total': netoTotal,
      'importe_lote': importeLote,
      'estado': estado,
    };
  }

  static DateTime _fecha(dynamic valor) {
    if (valor is DateTime) return valor;
    if (valor != null && valor.toString().isNotEmpty) {
      return DateTime.tryParse(valor.toString()) ?? DateTime.now();
    }
    return DateTime.now();
  }

  bool get esPagable => estado == 'listo' && pendientesPago > 0;
}
