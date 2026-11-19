import 'package:aerolinea/screens/auth/login_admin.dart';
import 'package:aerolinea/screens/auth/login_personal.dart';
import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

class LoginDesktopScreen extends StatefulWidget {
  const LoginDesktopScreen({super.key});

  @override
  State<LoginDesktopScreen> createState() => _LoginDesktopScreenState();
}

class _LoginDesktopScreenState extends State<LoginDesktopScreen> {
  bool _isDark = false;

  void _toggleTheme() => setState(() => _isDark = !_isDark);

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isDark = _isDark;
    final bgColor = isDark ? DarkColors.background : LightColors.background;
    final textColor = isDark ? DarkColors.text : LightColors.text;
    final mutedColor = isDark ? DarkColors.muted : LightColors.muted;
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
              color: isDark ? const Color(0xFF16252B) : Colors.white,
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
                                  const SizedBox(height: 40),
                                  Text(
                                    'Selecciona el tipo de acceso',
                                    style: TextStyle(color: textColor, fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 24),
                                  _buildAccessCard(Icons.person, 'Personal', 'Acceso para tripulantes y personal de tierra', () => Navigator.pushReplacementNamed(context, '/login-personal'), isDark, primaryColor, textColor, mutedColor),
                                  const SizedBox(height: 16),
                                  _buildAccessCard(Icons.admin_panel_settings, 'Administración', 'Acceso para personal administrativo y operaciones', () => Navigator.pushReplacementNamed(context, '/login-admin'), isDark, primaryColor, textColor, mutedColor),
                                  const Spacer(),
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 32),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(_isDark ? Icons.light_mode : Icons.dark_mode, size: 18, color: mutedColor),
                                        const SizedBox(width: 8),
                                        Text(
                                          _isDark ? 'Tema claro' : 'Tema oscuro',
                                          style: TextStyle(color: mutedColor, fontSize: 13),
                                        ),
                                        const SizedBox(width: 8),
                                        IconButton(
                                          icon: const Icon(Icons.brightness_6, size: 20),
                                          onPressed: _toggleTheme,
                                          color: primaryColor,
                                        ),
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
                                color: isDark ? const Color(0xFF0F2025) : const Color(0xFFE8F3EE),
                                borderRadius: const BorderRadius.only(
                                  topRight: Radius.circular(24),
                                  bottomRight: Radius.circular(24),
                                ),
                              ),
                              child: const Center(
                                child: Icon(
                                  Icons.flight_takeoff,
                                  size: 80,
                                  color: Color(0xFF16654E),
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

  Widget _buildAccessCard(IconData icon, String title, String subtitle, VoidCallback onPressed, bool isDark, Color primaryColor, Color textColor, Color mutedColor) {
    return InkWell(
      onTap: onPressed,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1F3339) : const Color(0xFFF5FAF7),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: isDark ? Colors.white10 : const Color(0xFFD4E5D9)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: primaryColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: primaryColor, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(color: textColor, fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(color: mutedColor, fontSize: 12),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: mutedColor, size: 20),
          ],
        ),
      ),
    );
  }
}
