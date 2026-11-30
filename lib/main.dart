import 'package:aerolinea/controllers/home_cliente_controller.dart';
import 'package:aerolinea/screens/auth/login_screen.dart';
import 'package:aerolinea/styles/app_theme.dart';
import 'package:aerolinea/styles/dark/dark_theme.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(
    ChangeNotifierProvider(
      create: (_) => HomeClienteController(),
      child: const Aerolinea2TorresApp(),
    ),
  );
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

      // La app está enfocada únicamente a móvil (y web para pruebas rápidas).
      home: const LoginScreen(),
    );
  }
}
