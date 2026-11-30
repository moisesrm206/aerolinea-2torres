import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Un campo del perfil ya ubicado en el documento (ruta completa y valor).
class PerfilCampo {
  PerfilCampo(this.ruta, this.valor);
  final String ruta; // por ejemplo "datos_cliente.pasaporte"
  final dynamic valor;
}

class PerfilData {
  PerfilData({required this.ref, required this.datos, required this.uid});

  final DocumentReference<Map<String, dynamic>> ref;
  final Map<String, dynamic> datos;
  final String uid;

  dynamic _leer(String ruta) {
    dynamic actual = datos;
    for (final p in ruta.split('.')) {
      if (actual is Map && actual.containsKey(p)) {
        actual = actual[p];
      } else {
        return null;
      }
    }
    return actual;
  }

  /// Busca el primer nombre candidato que exista, primero dentro de
  /// datos_cliente y luego en la raíz del documento. Si ninguno existe,
  /// devuelve la ruta del primer candidato con valor nulo.
  PerfilCampo resolver(List<String> candidatos) {
    for (final raiz in const ['datos_cliente.', '']) {
      for (final c in candidatos) {
        final v = _leer('$raiz$c');
        if (v != null && v is! Map) return PerfilCampo('$raiz$c', v);
      }
    }
    return PerfilCampo('datos_cliente.${candidatos.first}', null);
  }
}

class PerfilService {
  Future<PerfilData> cargar() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) throw StateError('No hay una sesión iniciada.');

    final col = FirebaseFirestore.instance.collection('USUARIOS');

    // El UID puede ser el ID del documento o un campo del documento
    var doc = await col.doc(user.uid).get();
    if (!doc.exists) {
      final q = await col.where('uid', isEqualTo: user.uid).limit(1).get();
      if (q.docs.isEmpty) throw StateError('No se encontró tu perfil.');
      doc = q.docs.first;
    }
    return PerfilData(
      ref: doc.reference,
      datos: doc.data() ?? {},
      uid: user.uid,
    );
  }
}