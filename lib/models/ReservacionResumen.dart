
class ReservacionResumen {
  const ReservacionResumen({
    required this.id,
    required this.codigo,
    required this.pasajero,
    required this.vueloNumero,
    required this.ruta,
    required this.fecha,
    required this.asiento,
    required this.base,
    required this.impuestos,
    required this.total,
    required this.estadoPago,
  });

  final String id, codigo, pasajero, vueloNumero, ruta, fecha, asiento;
  final String estadoPago;
  final double base, impuestos, total;
}