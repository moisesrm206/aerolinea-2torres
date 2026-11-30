class BiTorresMovimiento {
  BiTorresMovimiento(this.fecha, this.ruta, this.puntos);
  final DateTime fecha;
  final String ruta;
  final int puntos;
}

class BiTorresResumen {
  BiTorresResumen({
    required this.nombre, required this.nivel, required this.puntos,
    required this.idSocio, required this.puntosMeta,
    required this.siguienteNivel, required this.movimientos,
  });
  final String nombre, nivel, idSocio, siguienteNivel;
  final int puntos, puntosMeta;
  final List<BiTorresMovimiento> movimientos;

  double get progreso =>
      puntosMeta == 0 ? 1.0 : (puntos / puntosMeta).clamp(0.0, 1.0);
}
