import 'package:aerolinea/dao/i_pase_abordar_dao.dart';
import 'package:aerolinea/dao/pase_abordar_dao_impl.dart';
import '../models/pase_abordar.dart';

/// Servicio de negocio para la entidad PaseAbordar.
/// Delega las operaciones de persistencia en un [IPaseAbordarDao].
class PaseAbordarService {
  final IPaseAbordarDao dao;

  PaseAbordarService({IPaseAbordarDao? dao})
      : dao = dao ?? PaseAbordarDaoImpl();

  Future<void> insertarPase(PaseAbordar pase) async {
    await dao.insertar(pase);
  }

  Future<void> actualizarPase(String id, PaseAbordar pase) async {
    await dao.actualizar(id, pase);
  }

  Future<void> eliminarPase(String id) async {
    await dao.eliminar(id);
  }

  Future<PaseAbordar?> obtenerPasePorId(String id) async {
    return await dao.obtenerPorId(id);
  }

  Future<List<PaseAbordar>> obtenerTodosLosPases() async {
    return await dao.obtenerTodos();
  }

  Stream<List<PaseAbordar>> obtenerTodosLosPasesStream() {
    return dao.obtenerTodosStream();
  }

  Future<List<PaseAbordar>> obtenerPasesPorCampo(
      String campo, dynamic valor) async {
    return await dao.obtenerPorCampo(campo, valor);
  }

  /// Devuelve el pase de abordar de una reservación, si ya se generó.
  Future<PaseAbordar?> obtenerPorReservacion(String idReservacion) {
    return dao.obtenerPorReservacion(idReservacion);
  }

  /// Crea (o devuelve, si ya existe) el pase de abordar de una reservación.
  ///
  /// Es idempotente: si la reservación ya tiene un pase, no genera otro.
  Future<PaseAbordar> crearParaReservacion({
    required String idReservacion,
    required String grupoAbordaje,
    required String codigoReserva,
    required String asiento,
  }) async {
    if (idReservacion.isEmpty) {
      throw ArgumentError('La reservación es obligatoria para el check-in.');
    }

    final existente = await dao.obtenerPorReservacion(idReservacion);
    if (existente != null) return existente;

    final idPase = dao.generarId();
    final codigoReservaFinal = codigoReserva.isEmpty
        ? idReservacion.substring(0, 8).toUpperCase()
        : codigoReserva;
    final asientoFinal = asiento.trim().toUpperCase();
    final pase = PaseAbordar(
      idPase: idPase,
      idReservacion: idReservacion,
      grupoAbordaje: grupoAbordaje,
      codigoQr: 'AERA:$codigoReservaFinal:$idReservacion:$asientoFinal:$idPase',
      estadoCheckin: 'confirmado',
      fechaEmision: DateTime.now(),
    );
    await dao.insertar(pase);
    return pase;
  }
}
