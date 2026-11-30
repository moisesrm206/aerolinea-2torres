import '../models/reservacion.dart';

/// Interfaz DAO para la entidad Reservacion.
abstract class IReservacionDao {
  Future<String> insertar(Reservacion reservacion);
  Future<String> crearPendienteConAsientos(
    Reservacion reservacion,
    List<String> asientos,
  );
  Future<void> rechazarYLiberarAsientos(String id);
  Future<void> marcarCheckIn({required String id, required String idPase});
  Future<void> cancelar({
    required String id,
    required String motivo,
    required double importePagado,
    required double penalizacion,
    required double montoReembolso,
    required String metodoReembolso,
    required String comprobante,
  });
  Future<void> guardarFactura({
    required String id,
    required Map<String, dynamic> factura,
  });
  Future<Map<String, dynamic>?> obtenerFactura(String id);
  Future<void> cambiarAsiento({
    required String id,
    required String usuarioId,
    required String asiento,
  });
  Future<void> actualizar(String id, Reservacion reservacion);
  Future<void> eliminar(String id);
  Future<Reservacion?> obtenerPorId(String id);
  Future<List<Reservacion>> obtenerTodos();
  Stream<List<Reservacion>> obtenerTodosStream();
  Future<List<Reservacion>> obtenerPorCampo(String campo, dynamic valor);
}
