import 'package:aerolinea/screens/auth/login_personal.dart';
import 'package:aerolinea/screens/desktop/dashboard_screen.dart';
import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

class LoginAdminScreen extends StatefulWidget {
  const LoginAdminScreen({super.key});

  @override
  State<LoginAdminScreen> createState() => _LoginAdminScreenState();
}

class _LoginAdminScreenState extends State<LoginAdminScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _passwordVisible = false;
  bool _isDark = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _continue() {
    Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const DashboardScreen()));
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark = _isDark;
    final bgColor = isDark ? DarkColors.background : LightColors.background;
    final surfaceColor = isDark ? DarkColors.surface : LightColors.surface;
    final textColor = isDark ? DarkColors.text : LightColors.text;
    final mutedColor = isDark ? DarkColors.muted : LightColors.muted;
    final borderColor = isDark ? DarkColors.border : LightColors.border;
    final primaryColor = isDark ? DarkColors.primary : LightColors.primary;
    final boxWidth = size.width.clamp(400.0, 900.0);
    final boxHeight = size.height.clamp(400.0, 700.0);

    return Scaffold(
      backgroundColor: bgColor,
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: boxWidth, maxHeight: boxHeight),
          child: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: BoxDecoration(
              color: surfaceColor,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.15),
                  blurRadius: 32,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Column(
              children: [
                Expanded(
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      return Row(
                        children: [
                          Flexible(
                            flex: 2,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: bgColor,
                                borderRadius: const BorderRadius.only(
                                  topLeft: Radius.circular(24),
                                  bottomLeft: Radius.circular(24),
                                ),
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Icon(Icons.flight, size: 48, color: Color(0xFF16654E)),
                                  const SizedBox(height: 24),
                                  Text(
                                    'Aerolíneas 2Torres',
                                    style: TextStyle(color: textColor, fontSize: 32, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'CENTRO DE OPERACIONES',
                                    style: TextStyle(color: mutedColor, fontSize: 13, fontWeight: FontWeight.w600, letterSpacing: 1.5),
                                  ),
                                  const Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(horizontal: 48),
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          'PORTAL ADMINISTRATIVO',
                                          style: TextStyle(color: primaryColor, fontSize: 12, fontWeight: FontWeight.bold),
                                        ),
                                        const SizedBox(height: 32),
                                        Text(
                                          'La operación,\nbajo tu control.',
                                          style: TextStyle(color: textColor, fontSize: 36, fontWeight: FontWeight.bold, height: 1.2),
                                        ),
                                        const SizedBox(height: 32),
                                        Text(
                                          'Coordina vuelos, recursos y equipos desde un solo lugar.',
                                          style: TextStyle(color: mutedColor, fontSize: 16, height: 1.5),
                                        ),
                                        const Spacer(),
                                        Text(
                                          'Aerolíneas 2Torres · Gestión de vuelos',
                                          style: TextStyle(color: mutedColor, fontSize: 14),
                                        ),
                                        const SizedBox(height: 48),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Flexible(
                            flex: 1,
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: surfaceColor,
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(24),
                                  bottomRight: Radius.circular(24),
                                ),
                              ),
                              child: Center(
                                child: SingleChildScrollView(
                                  child: Container(
                                    width: 440,
                                    padding: const EdgeInsets.all(32),
                                    decoration: BoxDecoration(
                                      color: surfaceColor,
                                      borderRadius: BorderRadius.circular(20),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withValues(alpha: isDark ? 0.3 : 0.1),
                                          blurRadius: 24,
                                          offset: const Offset(0, 8),
                                        ),
                                      ],
                                    ),
                                    child: _buildForm(context, isDark, surfaceColor, textColor, mutedColor, primaryColor),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildForm(BuildContext context, bool isDark, Color surfaceColor, Color textColor, Color mutedColor, Color primaryColor) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: () => Navigator.pushReplacementNamed(context, '/login-personal'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: isDark ? Colors.white70 : const Color(0xFF587267),
                  backgroundColor: Colors.transparent,
                  side: BorderSide(color: isDark ? Colors.white30 : const Color(0xFF587267)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                child: const Text(
                  'Personal',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: primaryColor,
                  side: BorderSide(color: primaryColor),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                child: const Text(
                  'Administración',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
        Text(
          'Acceso de administración',
          style: TextStyle(color: textColor, fontSize: 28, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          'Ingresa con tu cuenta administrativa de Aerolíneas 2Torres.',
          style: TextStyle(color: mutedColor, fontSize: 14),
        ),
        const SizedBox(height: 32),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFF1F7FD).withValues(alpha: 0.5),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: primaryColor.withValues(alpha: 0.3)),
          ),
          child: Text(
            'Acceso exclusivo para usuarios autorizados.\nTus permisos determinan las acciones disponibles.',
            style: TextStyle(color: mutedColor, fontSize: 13, height: 1.4),
          ),
        ),
        const SizedBox(height: 32),
        Text(
          'Correo corporativo',
          style: TextStyle(color: isDark ? Colors.white70 : const Color(0xFF587267), fontSize: 13, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        _buildInputField(_emailController, 'administrador@2torres.com', Icons.email, false, isDark),
        const SizedBox(height: 24),
        Text(
          'Contraseña',
          style: TextStyle(color: isDark ? Colors.white70 : const Color(0xFF587267), fontSize: 13, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 8),
        _buildInputField(_passwordController, 'Ingresa tu contraseña', Icons.lock, true, isDark),
        const SizedBox(height: 24),
        SizedBox(
          height: 52,
          child: FilledButton.icon(
            onPressed: _continue,
            icon: const Icon(Icons.admin_panel_settings, size: 20),
            label: const Text(
              'Ingresar a administración',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
          ),
        ),
        const SizedBox(height: 24),
        TextButton(
          onPressed: () {},
          child: Text(
            '¿Olvidaste tu contraseña?',
            style: TextStyle(color: primaryColor, fontSize: 13, fontWeight: FontWeight.w600),
          ),
        ),
        const SizedBox(height: 32),
        Row(
          children: [
            Expanded(child: Divider(color: mutedColor.withValues(alpha: 0.3))),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Text('O', style: TextStyle(color: mutedColor, fontSize: 12)),
            ),
            Expanded(child: Divider(color: mutedColor.withValues(alpha: 0.3))),
          ],
        ),
        const SizedBox(height: 16),
        TextButton(
          onPressed: () {},
          child: Text(
            '¿Necesitas permisos? Contacta al administrador.',
            style: TextStyle(color: mutedColor, fontSize: 13),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(_isDark ? Icons.light_mode : Icons.dark_mode, size: 18, color: mutedColor),
            const SizedBox(width: 8),
            Text(_isDark ? 'Tema claro' : 'Tema oscuro', style: TextStyle(color: mutedColor, fontSize: 13)),
            const SizedBox(width: 8),
            IconButton(icon: const Icon(Icons.brightness_6, size: 20), onPressed: () => setState(() => _isDark = !_isDark), color: primaryColor),
          ],
        ),
      ],
    );
  }

  Widget _buildInputField(TextEditingController controller, String hint, IconData icon, bool isPassword, bool isDark) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF16252B) : const Color(0xFFF5FAF7),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isDark ? Colors.white24 : const Color(0xFFD4E5D9)),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword && !_passwordVisible,
        style: TextStyle(color: isDark ? Colors.white : const Color(0xFF173C31), fontSize: 14),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: isDark ? Colors.white38 : const Color(0xFF8FA39C), fontSize: 14),
          prefixIcon: Icon(icon, color: const Color(0xFF16654E), size: 20),
          suffixIcon: isPassword
              ? IconButton(
                  icon: Icon(
                    _passwordVisible ? Icons.visibility : Icons.visibility_off,
                    color: const Color(0xFF8FA39C),
                    size: 20,
                  ),
                  onPressed: () => setState(() => _passwordVisible = !_passwordVisible),
                )
              : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }
}
