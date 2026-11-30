
class Equipaje {
  final String idEquipaje;
  final String idReservacion;
  final String tipo;
  final double pesoKg;
  final double pesoExcedente;
  final double cargoExcedente;
  final double cargoAdicional;
  final String codigoEtiqueta;
  final String estadoRastreo;

  Equipaje({
    required this.idEquipaje,
    required this.idReservacion,
    required this.tipo,
    required this.pesoKg,
    required this.pesoExcedente,
    required this.cargoExcedente,
    required this.cargoAdicional,
    required this.codigoEtiqueta,
    required this.estadoRastreo,
  });

  factory Equipaje.fromMap(Map<String, dynamic> map) {
    return Equipaje(
      idEquipaje: map['id_equipaje'] ?? '',
      idReservacion: map['id_reservacion'] ?? '',
      tipo: map['tipo'] ?? '',
      pesoKg: (map['peso_kg'] ?? 0).toDouble(),
      pesoExcedente: (map['peso_excedente'] ?? 0).toDouble(),
      cargoExcedente: (map['cargo_excedente'] ?? 0).toDouble(),
      cargoAdicional: (map['cargo_adicional'] ?? 0).toDouble(),
      codigoEtiqueta: map['codigo_etiqueta'] ?? '',
      estadoRastreo: map['estado_retiro'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id_equipaje': idEquipaje,
      'id_reservacion': idReservacion,
      'tipo': tipo,
      'peso_kg': pesoKg,
      'peso_excedente': pesoExcedente,
      'cargo_excedente': cargoExcedente,
      'cargo_adicional': cargoAdicional,
      'codigo_etiqueta': codigoEtiqueta,
      'estado_retiro': estadoRastreo,
    };
  }
}
