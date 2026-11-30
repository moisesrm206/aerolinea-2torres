import 'package:firebase_auth/firebase_auth.dart';
import 'package:aerolinea/models/usuario.dart';
import 'package:aerolinea/services/auth_service.dart';

import 'base_controller.dart';

/// Controlador para la pantalla de inicio de sesión.
/// Conecta el login con Firebase Auth y la capa de usuarios (Firestore).
class LoginController extends BaseController {
  final AuthService _authService;

  LoginController({AuthService? authService})
    : _authService = authService ?? AuthService();

  Usuario? _usuario;
  Usuario? get usuario => _usuario;

  /// Método base para el botón de iniciar sesión.
  /// Llama a Firebase Auth y, con el uid obtenido, carga el
  /// documento de usuario desde Firestore (`usuarios/{uid}`).
  Future<void> iniciarSesion({
    required String correo,
    required String password,
  }) async {
    setLoading(true);
    try {
      final usuario = await _authService.iniciarSesion(
        correo: correo,
        password: password,
      );
      if (!usuario.activo) {
        await _authService.cerrarSesion();
        setError('Tu cuenta está inactiva. Contacta con soporte.');
        return;
      }
      if (usuario.rol != 'cliente') {
        await _authService.cerrarSesion();
        setError('Esta aplicación no está habilitada para tu tipo de cuenta.');
        return;
      }

      _usuario = usuario;
      setSuccess('Inicio de sesión exitoso');
    } catch (e) {
      setError(_mensajeError(e));
    }
  }

  String _mensajeError(Object error) {
    if (error is AuthServiceException) return error.message;

    if (error is FirebaseAuthException) {
      return switch (error.code) {
        'invalid-credential' ||
        'user-not-found' ||
        'wrong-password' => 'El correo o la contraseña no son correctos.',
        'user-disabled' => 'Esta cuenta está deshabilitada.',
        'too-many-requests' =>
          'Hubo demasiados intentos. Espera un momento e inténtalo de nuevo.',
        'network-request-failed' =>
          'No hay conexión. Verifica tu internet e inténtalo de nuevo.',
        _ => 'No se pudo iniciar sesión. Inténtalo de nuevo.',
      };
    }

    if (error is FirebaseException) {
      return switch (error.code) {
        'permission-denied' =>
          'No se pudo consultar tu perfil. Contacta con soporte.',
        'unavailable' =>
          'El servicio no está disponible. Inténtalo de nuevo más tarde.',
        _ => 'No se pudo consultar tu perfil. Inténtalo de nuevo.',
      };
    }

    return 'No se pudo iniciar sesión. Inténtalo de nuevo.';
  }

  /// Método base para el botón de registrar usuario.
  /// Crea el usuario en Firebase Auth y su documento en Firestore
  /// asociado al uid generado por el auth.
  Future<void> registrarUsuario({
    required Usuario usuario,
    required String password,
  }) async {
    setLoading(true);
    try {
      final usuarioRegistrado = await _authService.registrarUsuario(
        correo: usuario.correo,
        password: password,
        nombreCompleto: usuario.nombreCompleto,
        username: usuario.username,
        telefono: usuario.telefono,
        rol: usuario.rol,
      );
      _usuario = usuarioRegistrado;
      setSuccess('Usuario registrado correctamente');
    } catch (e) {
      setError('Error al registrar usuario: $e');
    }
  }

  /// Método base para el botón de limpiar formulario.
  void limpiarFormulario() {
    _usuario = null;
    clearMessages();
  }
}
