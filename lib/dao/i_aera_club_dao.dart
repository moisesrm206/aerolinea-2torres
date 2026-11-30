import '../models/viajero_frecuente.dart';

/// Interfaz DAO para la inscripción y consulta de Aera Club (Viajero Frecuente).
///
/// Los datos se guardan embebidos en `USUARIOS/<uid>.datos_cliente.viajero_frecuente`.
abstract class IAeraClubDao {
  Future<ViajeroFrecuente?> obtenerViajeroFrecuente(String uid);

  Future<void> inscribirViajeroFrecuente({
    required String uid,
    required ViajeroFrecuente viajero,
    required Map<String, dynamic> preferencias,
  });
}
