import '../dao/aera_club_dao_impl.dart';
import '../dao/i_aera_club_dao.dart';
import '../models/preferencias_cliente.dart';
import '../models/viajero_frecuente.dart';

/// Servicio de negocio para la inscripción al programa Aera Club.
///
/// Los datos del viajero frecuente y las preferencias se guardan embebidos en
/// `USUARIOS/<uid>.datos_cliente`.
class AeraClubService {
  final IAeraClubDao _dao;

  AeraClubService({IAeraClubDao? dao}) : _dao = dao ?? AeraClubDaoImpl();

  /// Consulta si el usuario ya tiene membresía de Aera Club.
  Future<ViajeroFrecuente?> obtenerViajeroFrecuente(String uid) =>
      _dao.obtenerViajeroFrecuente(uid);

  /// Inscribe al usuario en Aera Club y guarda sus preferencias de viaje.
  ///
  /// Lanza [StateError] si el usuario ya está inscrito.
  Future<void> inscribir({
    required String uid,
    required String nombre,
    required String email,
    required String asientoPreferido,
    required String preferenciaAlimentos,
  }) async {
    final yaInscrito = await _dao.obtenerViajeroFrecuente(uid);
    if (yaInscrito != null) {
      throw StateError('Ya estás inscrito en Aera Club.');
    }

    final numeroViajero = _generarNumeroViajero();
    final ahora = DateTime.now();

    final viajero = ViajeroFrecuente(
      numeroViajero: numeroViajero,
      nivel: 'Plata',
      millasAcumuladas: 0,
      fechaInscripcion: ahora,
      activo: true,
      codigoAerolinea: '2T',
    );

    final preferencias = PreferenciasCliente(
      asientoPreferido: asientoPreferido.isEmpty ? null : asientoPreferido,
      comidaPreferida: preferenciaAlimentos.isEmpty
          ? null
          : preferenciaAlimentos,
      idiomaPreferido: 'es',
      necesitaAsistencia: false,
      canalesNotificacion: [email],
      idiomaComunicacion: 'es',
    );

    await _dao.inscribirViajeroFrecuente(
      uid: uid,
      viajero: viajero,
      preferencias: preferencias.toMap(),
    );
  }

  String _generarNumeroViajero() {
    final folio = DateTime.now().millisecondsSinceEpoch % 1000000;
    return '2T-FF-${folio.toString().padLeft(6, '0')}';
  }
}
