import 'dart:io';
import 'package:flutter/foundation.dart';

/// Utilidad para detectar la plataforma actual y decidir qué vistas mostrar.
class PlatformUtils {
  PlatformUtils._();

  /// Retorna true si la app corre en Android (móvil nativo, no web).
  static bool get isAndroidMobile => !kIsWeb && Platform.isAndroid;

  /// Retorna true si la app corre en Windows (escritorio nativo, no web).
  static bool get isWindows => !kIsWeb && Platform.isWindows;

  /// Retorna true si la app corre en navegador web.
  static bool get isWeb => kIsWeb;

  /// Retorna true si la app corre en escritorio (Windows, macOS, Linux nativo).
  static bool get isDesktop =>
      !kIsWeb && (Platform.isWindows || Platform.isMacOS || Platform.isLinux);

  /// Retorna true si la app debe usar vistas móviles (Android nativo o web móvil).
  static bool get useMobileViews => isAndroidMobile;

  /// Retorna true si la app debe usar vistas de escritorio.
  /// En web, se considera escritorio si no es móvil.
  static bool get useDesktopViews =>
      isDesktop || (isWeb && !isAndroidMobile);

  /// Nombre legible de la plataforma actual.
  static String get platformName {
    if (isAndroidMobile) return 'Android';
    if (isWeb) return 'Web';
    if (!kIsWeb) {
      if (Platform.isWindows) return 'Windows';
      if (Platform.isMacOS) return 'macOS';
      if (Platform.isLinux) return 'Linux';
    }
    return 'Desconocida';
  }
}
