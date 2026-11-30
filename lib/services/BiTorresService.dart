import 'package:aerolinea/models/BiTorresMovimiento.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class BiTorresService {
  final _db = FirebaseFirestore.instance;

  // Los umbrales distintos de Plata a Oro son supuestos; ajústalos.
  static const _metas = {'plata': ('Oro', 20000), 'oro': ('Platino', 50000)};

  Future<BiTorresResumen> cargarResumen() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Sin sesión');

    // Perfil: el UID puede ser el ID del documento o un campo
    Map<String, dynamic>? perfil =
        (await _db.collection('USUARIOS').doc(uid).get()).data();
    if (perfil == null) {
      final q = await _db
          .collection('USUARIOS')
          .where('uid', isEqualTo: uid)
          .limit(1)
          .get();
      if (q.docs.isNotEmpty) perfil = q.docs.first.data();
    }
    if (perfil == null) throw Exception('Perfil no encontrado');
    final cliente =
        (perfil['datos_cliente'] as Map?)?.cast<String, dynamic>() ?? {};

    // Reservaciones del usuario (sin orderBy, para no pedir índice)
    final res = await _db
        .collection('RESERVACIONES')
        .where('id_usuario', isEqualTo: uid)
        .get();

    final hoy = DateTime.now();
    final movs = <BiTorresMovimiento>[];
    for (final d in res.docs) {
      final r = d.data();
      final estado = (r['estado'] ?? '').toString().toLowerCase();
      if (estado.contains('cancel')) continue; // sin puntos por cancelaciones
      final fecha = DateTime.tryParse((r['fecha_vuelo'] ?? '').toString());
      if (fecha == null || fecha.isAfter(hoy))
        continue; // solo después de volar
      final base = (r['tarifa_base'] as num?)?.toDouble() ?? 0;
      movs.add(
        BiTorresMovimiento(
          fecha,
          (r['ruta'] ?? '').toString(),
          (base / 10).floor(),
        ),
      );
    }
    movs.sort((a, b) => b.fecha.compareTo(a.fecha));

    final vf = cliente['viajero_frecuente'] as Map?;
    final puntos =
        (cliente['puntos'] as num?)?.toInt() ??
        (vf?['millas_acumuladas'] as num?)?.toInt() ??
        movs.fold<int>(0, (s, m) => s + m.puntos);

    final nivel = (cliente['nivel_aera_club'] ?? vf?['nivel'] ?? 'Plata')
        .toString();
    final meta = _metas[nivel.toLowerCase()];

    final nombre = (perfil['nombre_completo'] ?? 'Cliente').toString();
    return BiTorresResumen(
      nombre: nombre.split(' ').first,
      nivel: nivel,
      puntos: puntos,
      idSocio:
          (cliente['id_socio'] ??
                  vf?['numero_viajero'] ??
                  'AC-${uid.substring(0, 6).toUpperCase()}')
              .toString(),
      puntosMeta: meta?.$2 ?? 0,
      siguienteNivel: meta?.$1 ?? '',
      movimientos: movs.take(3).toList(),
    );
  }
}
