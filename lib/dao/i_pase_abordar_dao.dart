import '../models/pase_abordar.dart';

/// Interfaz DAO para la entidad PaseAbordar.
abstract class IPaseAbordarDao {
  Future<void> insertar(PaseAbordar pase);
  Future<void> actualizar(String id, PaseAbordar pase);
  Future<void> eliminar(String id);
  Future<PaseAbordar?> obtenerPorId(String id);
  Future<List<PaseAbordar>> obtenerTodos();
  Stream<List<PaseAbordar>> obtenerTodosStream();
  Future<List<PaseAbordar>> obtenerPorCampo(String campo, dynamic valor);

  /// Devuelve el pase asociado a una reservación, o `null` si aún no existe.
  Future<PaseAbordar?> obtenerPorReservacion(String idReservacion);

  /// Genera un identificador único para un pase nuevo.
  String generarId();
}
