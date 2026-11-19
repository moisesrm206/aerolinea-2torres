/// Modelo de nómina individual de un empleado para un periodo determinado.
/// Se usa en la vista "Nómina de empleados" y "Revisión y lote de nómina".
class Nomina {
  final String idNomina;
  final String idEmpleado;
  final String nombreEmpleado;
  final String numeroEmpleado;
  final String cargo;
  final double percepciones;
  final double deducciones;
  final double neto;
  final String estado; // 'lista_para_pago', 'pagada', 'en_revision'
  final DateTime fechaPeriodoInicio;
  final DateTime fechaPeriodoFin;
  final bool tieneIncidencia;
  final String? descripcionIncidencia;

  Nomina({
    required this.idNomina,
    required this.idEmpleado,
    required this.nombreEmpleado,
    required this.numeroEmpleado,
    required this.cargo,
    required this.percepciones,
    required this.deducciones,
    required this.neto,
    required this.estado,
    required this.fechaPeriodoInicio,
    required this.fechaPeriodoFin,
    this.tieneIncidencia = false,
    this.descripcionIncidencia,
  });

  factory Nomina.fromMap(Map<String, dynamic> map) {
    return Nomina(
      idNomina: map['id_nomina'] ?? '',
      idEmpleado: map['id_empleado'] ?? '',
      nombreEmpleado: map['nombre_empleado'] ?? '',
      numeroEmpleado: map['numero_empleado'] ?? '',
      cargo: map['cargo'] ?? '',
      percepciones: (map['percepciones'] ?? 0).toDouble(),
      deducciones: (map['deducciones'] ?? 0).toDouble(),
      neto: (map['neto'] ?? 0).toDouble(),
      estado: map['estado'] ?? 'lista_para_pago',
      fechaPeriodoInicio: _fecha(map['fecha_periodo_inicio']),
      fechaPeriodoFin: _fecha(map['fecha_periodo_fin']),
      tieneIncidencia: map['tiene_incidencia'] ?? false,
      descripcionIncidencia: map['descripcion_incidencia'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_nomina': idNomina,
      'id_empleado': idEmpleado,
      'nombre_empleado': nombreEmpleado,
      'numero_empleado': numeroEmpleado,
      'cargo': cargo,
      'percepciones': percepciones,
      'deducciones': deducciones,
      'neto': neto,
      'estado': estado,
      'fecha_periodo_inicio': fechaPeriodoInicio,
      'fecha_periodo_fin': fechaPeriodoFin,
      'tiene_incidencia': tieneIncidencia,
      'descripcion_incidencia': descripcionIncidencia,
    };
  }

  static DateTime _fecha(dynamic valor) {
    if (valor is DateTime) return valor;
    if (valor != null && valor.toString().isNotEmpty) {
      return DateTime.tryParse(valor.toString()) ?? DateTime.now();
    }
    return DateTime.now();
  }

  bool get esPagable => estado == 'lista_para_pago' && !tieneIncidencia;
}
