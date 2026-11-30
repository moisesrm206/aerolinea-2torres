import 'package:aerolinea/dao/i_reservacion_dao.dart';
import 'package:aerolinea/dao/reservacion_dao_impl.dart';

import '../models/reservacion.dart';

/// Servicio de negocio para la entidad Reservacion.
/// Delega las operaciones de persistencia en un [IReservacionDao].
class ReservacionService {
  final IReservacionDao dao;

  ReservacionService({IReservacionDao? dao})
    : dao = dao ?? ReservacionDaoImpl();

  Future<String> insertarReservacion(Reservacion reservacion) async {
    return dao.insertar(reservacion);
  }

  Future<String> crearPendienteConAsientos(
    Reservacion reservacion,
    List<String> asientos,
  ) {
    return dao.crearPendienteConAsientos(reservacion, asientos);
  }

  Future<void> rechazarYLiberarAsientos(String id) {
    return dao.rechazarYLiberarAsientos(id);
  }

  Future<void> marcarCheckIn({required String id, required String idPase}) {
    return dao.marcarCheckIn(id: id, idPase: idPase);
  }

  Future<void> cancelarReservacion({
    required String id,
    required String motivo,
    required double importePagado,
    required double penalizacion,
    required double montoReembolso,
    required String metodoReembolso,
    required String comprobante,
  }) {
    return dao.cancelar(
      id: id,
      motivo: motivo,
      importePagado: importePagado,
      penalizacion: penalizacion,
      montoReembolso: montoReembolso,
      metodoReembolso: metodoReembolso,
      comprobante: comprobante,
    );
  }

  Future<void> guardarFactura({
    required String id,
    required Map<String, dynamic> factura,
  }) {
    return dao.guardarFactura(id: id, factura: factura);
  }

  Future<Map<String, dynamic>?> obtenerFactura(String id) {
    return dao.obtenerFactura(id);
  }

  Future<void> cambiarAsiento({
    required String id,
    required String usuarioId,
    required String asiento,
  }) {
    return dao.cambiarAsiento(id: id, usuarioId: usuarioId, asiento: asiento);
  }

  Future<void> actualizarReservacion(String id, Reservacion reservacion) async {
    await dao.actualizar(id, reservacion);
  }

  Future<void> eliminarReservacion(String id) async {
    await dao.eliminar(id);
  }

  Future<Reservacion?> obtenerReservacionPorId(String id) async {
    return await dao.obtenerPorId(id);
  }

  Future<List<Reservacion>> obtenerTodasLasReservaciones() async {
    return await dao.obtenerTodos();
  }

  Stream<List<Reservacion>> obtenerTodasLasReservacionesStream() {
    return dao.obtenerTodosStream();
  }

  Future<List<Reservacion>> obtenerReservacionesPorCampo(
    String campo,
    dynamic valor,
  ) async {
    return await dao.obtenerPorCampo(campo, valor);
  }
}
