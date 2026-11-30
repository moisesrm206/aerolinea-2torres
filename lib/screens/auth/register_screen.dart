import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../controllers/home_cliente_controller.dart';
import '../../controllers/login_controller.dart';
import '../../models/usuario.dart';
import '../../styles/app_text_styles.dart';
import '../mobile/home_cliente_screen.dart';

/// Pantalla de registro de una nueva cuenta.
/// Conecta el alta de usuario con Firebase Auth y Firestore.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nombreController = TextEditingController();
  final _usernameController = TextEditingController();
  final _correoController = TextEditingController();
  final _telefonoController = TextEditingController();
  final _passwordController = TextEditingController();
  final LoginController _loginController = LoginController();
  bool _passwordVisible = false;

  @override
  void dispose() {
    _nombreController.dispose();
    _usernameController.dispose();
    _correoController.dispose();
    _telefonoController.dispose();
    _passwordController.dispose();
    _loginController.dispose();
    super.dispose();
  }

  Future<void> _registrar() async {
    final usuario = Usuario(
      uid: '',
      nombreCompleto: _nombreController.text.trim(),
      username: _usernameController.text.trim(),
      correo: _correoController.text.trim(),
      telefono: _telefonoController.text.trim(),
      rol: 'cliente',
      activo: true,
      password: _passwordController.text,
    );

    await _loginController.registrarUsuario(
      usuario: usuario,
      password: _passwordController.text,
    );

    if (!mounted) return;
    if (_loginController.error == null) {
      final usuario = _loginController.usuario;
      if (usuario == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('No se pudo cargar el perfil del usuario.'),
          ),
        );
        return;
      }

      context.read<HomeClienteController>().setUsuario(usuario);
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF1F7FD),
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 64),
              Text(
                'Crea tu cuenta',
                style: AppTextStyles.headlineLarge.copyWith(
                  color: const Color(0xFF164C3B),
                  fontSize: 30,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Regístrate para gestionar tus vuelos',
                style: AppTextStyles.bodyMedium.copyWith(
                  color: const Color(0xFF587267),
                ),
              ),
              const SizedBox(height: 24),
              _FieldLabel(
                label: 'Nombre completo',
                child: TextField(
                  controller: _nombreController,
                  keyboardType: TextInputType.name,
                  decoration: const InputDecoration(
                    hintText: 'ejemplo@email.com',
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(14),
                      child: Icon(Icons.person_outline, size: 19),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _FieldLabel(
                label: 'Username',
                child: TextField(
                  controller: _usernameController,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    hintText: 'ejemplo',
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(14),
                      child: Icon(Icons.person_outline, size: 19),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _FieldLabel(
                label: 'Correo electrónico',
                child: TextField(
                  controller: _correoController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    hintText: 'ejemplo@email.com',
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(14),
                      child: Icon(Icons.email_outlined, size: 19),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _FieldLabel(
                label: 'Teléfono',
                child: TextField(
                  controller: _telefonoController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    hintText: '10 dígitos',
                    prefixIcon: Padding(
                      padding: EdgeInsets.all(14),
                      child: Icon(Icons.phone_outlined, size: 19),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              _FieldLabel(
                label: 'Contraseña',
                child: TextField(
                  controller: _passwordController,
                  obscureText: !_passwordVisible,
                  decoration: InputDecoration(
                    hintText: 'Contraseña',
                    prefixIcon: const Padding(
                      padding: EdgeInsets.all(14),
                      child: Icon(Icons.lock_outline, size: 19),
                    ),
                    suffixIcon: IconButton(
                      onPressed: () => setState(() => _passwordVisible = !_passwordVisible),
                      icon: const Icon(Icons.visibility_outlined),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              FilledButton.icon(
                onPressed: _registrar,
                icon: const Icon(Icons.arrow_right),
                label: const Text('Crear cuenta'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFC8E8D5),
                  foregroundColor: const Color(0xFF173C31),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  textStyle: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _FieldLabel extends StatelessWidget {
  const _FieldLabel({required this.label, required this.child});

  final String label;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.caption.copyWith(color: const Color(0xFF173C31)),
        ),
        const SizedBox(height: 6),
        child,
      ],
    );
  }
}

