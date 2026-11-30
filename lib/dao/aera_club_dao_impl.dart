import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/viajero_frecuente.dart';
import 'i_aera_club_dao.dart';

/// Implementación de [IAeraClubDao] usando Firebase Firestore.
///
/// Escribe `datos_cliente.viajero_frecuente` y `datos_cliente.preferencias`
/// dentro del documento de usuario en la colección `USUARIOS`.
class AeraClubDaoImpl implements IAeraClubDao {
  final CollectionReference<Map<String, dynamic>> _coleccion = FirebaseFirestore
      .instance
      .collection('USUARIOS');

  @override
  Future<ViajeroFrecuente?> obtenerViajeroFrecuente(String uid) async {
    final doc = await _coleccion.doc(uid).get();
    if (!doc.exists) return null;
    final data = doc.data();
    final datosCliente = data?['datos_cliente'];
    if (datosCliente is Map) {
      final vf = datosCliente['viajero_frecuente'];
      if (vf is Map) {
        return ViajeroFrecuente.fromMap(Map<String, dynamic>.from(vf));
      }
    }
    return null;
  }

  @override
  Future<void> inscribirViajeroFrecuente({
    required String uid,
    required ViajeroFrecuente viajero,
    required Map<String, dynamic> preferencias,
  }) async {
    final firestore = FirebaseFirestore.instance;
    final usuarioRef = _coleccion.doc(uid);

    await firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(usuarioRef);
      if (!snapshot.exists) {
        throw StateError('No se encontró el perfil de usuario.');
      }
      final data = snapshot.data()!;
      final datosCliente = Map<String, dynamic>.from(
        data['datos_cliente'] ?? {},
      );
      datosCliente['viajero_frecuente'] = viajero.toMap();
      datosCliente['preferencias'] = preferencias;
      transaction.update(usuarioRef, {'datos_cliente': datosCliente});
    });
  }
}
