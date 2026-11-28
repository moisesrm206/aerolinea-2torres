import 'package:flutter/material.dart';

import '../../../styles/light/light_colors.dart';

/// Scaffold compartido por las pantallas del flujo de reservación.
class MobileScaffold extends StatelessWidget {
  const MobileScaffold({
    super.key,
    required this.body,
    required this.selectedIndex,
    this.title,
    this.subtitle,
    this.onBack,
  });

  final Widget body;
  final int selectedIndex;
  final String? title;
  final String? subtitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      appBar: title == null
          ? null
          : AppBar(
              backgroundColor: LightColors.background,
              foregroundColor: LightColors.text,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack ?? () => Navigator.pop(context),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title!,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        color: LightColors.muted,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
      body: SafeArea(top: title == null, bottom: false, child: body),
      bottomNavigationBar: MobileBottomNavigation(selectedIndex: selectedIndex),
    );
  }
}

/// Navegación inferior compartida por el flujo de reservación.
class MobileBottomNavigation extends StatelessWidget {
  const MobileBottomNavigation({super.key, required this.selectedIndex});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      height: 72,
      backgroundColor: LightColors.surface,
      indicatorColor: const Color(0xFFE3F2E8),
      selectedIndex: selectedIndex,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Inicio'),
        NavigationDestination(
          icon: Icon(Icons.confirmation_number_outlined),
          label: 'Mis vuelos',
        ),
        NavigationDestination(
          icon: Icon(Icons.bar_chart_outlined),
          label: 'Actividad',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Perfil',
        ),
      ],
    );
  }
}
