import 'package:aerolinea/screens/auth/login_admin.dart';
import 'package:aerolinea/screens/auth/login_desktop.dart';
import 'package:aerolinea/screens/auth/login_personal.dart';
import 'package:aerolinea/screens/auth/login_screen.dart';
import 'package:aerolinea/screens/desktop/asignar_tripulacion_screen.dart';
import 'package:aerolinea/screens/desktop/crear_horario_screen.dart';
import 'package:aerolinea/screens/desktop/dashboard_screen.dart';
import 'package:aerolinea/screens/desktop/eliminar_horario_screen.dart';
import 'package:aerolinea/screens/desktop/gestion_empleados_screen.dart';
import 'package:aerolinea/screens/desktop/gestion_vuelos_screen.dart';
import 'package:aerolinea/screens/desktop/lote_nomina_screen.dart';
import 'package:aerolinea/screens/desktop/nomina_empleados_screen.dart';
import 'package:aerolinea/screens/desktop/registro_empleado_screen.dart';
import 'package:aerolinea/styles/app_theme.dart';
import 'package:aerolinea/styles/dark/dark_theme.dart';
import 'package:aerolinea/utils/platform.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const Aerolinea2TorresApp());
}

/// Pantalla inicial según la plataforma.
Widget _getHomeScreen() {
  if (PlatformUtils.useDesktopViews) {
    return const LoginDesktopScreen();
  }
  return const LoginScreen();
}

class Aerolinea2TorresApp extends StatelessWidget {
  const Aerolinea2TorresApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Aerolíneas 2Torres',
      theme: appTheme,
      darkTheme: darkTheme,
      themeMode: ThemeMode.light,

      // Pantalla inicial según plataforma (Android móvil vs Windows/web escritorio)
      home: _getHomeScreen(),

      // Rutas nombradas para navegación entre pantallas de escritorio y móvil
      routes: {
        '/login-mobile': (_) => const LoginScreen(),
        '/login-desktop': (_) => const LoginDesktopScreen(),
        '/login-personal': (_) => const LoginPersonalScreen(),
        '/login-admin': (_) => const LoginAdminScreen(),
        '/dashboard': (_) => const DashboardScreen(),
        '/gestion-vuelos': (_) => const GestionVuelosScreen(),
        '/gestion-empleados': (_) => const GestionEmpleadosScreen(),
        '/nomina-empleados': (_) => const NominaEmpleadosScreen(),
        '/crear-horario': (_) => const CrearHorarioScreen(),
        '/asignar-tripulacion': (_) => const AsignarTripulacionScreen(),
        '/eliminar-horario': (_) => const EliminarHorarioScreen(),
        '/registro-empleado': (_) => const RegistroEmpleadoScreen(),
        '/lote-nomina': (_) => const LoteNominaScreen(),
      },
    );
  }
}
