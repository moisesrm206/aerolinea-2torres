import 'package:firebase_auth/firebase_auth.dart';
import 'package:aerolinea/dao/i_usuario_dao.dart';
import 'package:aerolinea/dao/usuario_dao_impl.dart';
import 'package:aerolinea/models/usuario.dart';

/// Servicio de autenticación con Firebase Auth.
/// Asocia el documento de usuario en Firestore (`usuarios/{uid}`) al uid
/// que genera el servicio de autenticación.
class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final IUsuarioDao _usuarioDao;

  AuthService({IUsuarioDao? usuarioDao})
    : _usuarioDao = usuarioDao ?? UsuarioDaoImpl();

  /// Inicia sesión con correo y contraseña.
  /// Al autenticarse correctamente, obtiene el uid del usuario autenticado
  /// y carga el documento de usuario desde Firestore (`usuarios/{uid}`).
  Future<Usuario> iniciarSesion({
    required String correo,
    required String password,
  }) async {
    final credencial = await _auth.signInWithEmailAndPassword(
      email: correo,
      password: password,
    );

    final String? uid = credencial.user?.uid;
    if (uid == null) {
      throw FirebaseAuthException(
        code: 'no-user',
        message: 'No se pudo obtener el usuario autenticado',
      );
    }

    final usuario = await _usuarioDao.obtenerPorId(uid);
    if (usuario == null) {
      await _auth.signOut();
      throw const AuthServiceException(
        'La autenticación fue correcta, pero no existe un perfil asociado. '
        'Contacta con soporte.',
      );
    }

    return usuario;
  }

  Future<void> cerrarSesion() => _auth.signOut();

  /// Registra un nuevo usuario en Firebase Auth y, al obtener el uid,
  /// crea su documento en Firestore (`usuarios/{uid}`) usando los campos
  /// del modelo [Usuario].
  Future<Usuario> registrarUsuario({
    required String correo,
    required String password,
    required String nombreCompleto,
    required String username,
    required String telefono,
    required String rol,
  }) async {
    final credencial = await _auth.createUserWithEmailAndPassword(
      email: correo,
      password: password,
    );

    final String uid = credencial.user!.uid;

    final usuario = Usuario(
      uid: uid,
      nombreCompleto: nombreCompleto,
      username: username,
      correo: correo,
      telefono: telefono,
      rol: rol,
      activo: true,
      password: password,
    );

    await _usuarioDao.insertar(usuario);
    return usuario;
  }
}

class AuthServiceException implements Exception {
  const AuthServiceException(this.message);

  final String message;
}
