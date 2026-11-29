import 'package:flutter/material.dart';

import '../../../styles/light/light_colors.dart';
import '../../../widgets/figma_asset.dart';
import 'app_bottom_navigation.dart';

/// Estructura compartida por las pantallas del flujo de reservación.
///
/// Reproduce el frame de Figma: encabezado de 66 px, contenido con padding
/// lateral de 24 px y navegación inferior opcional.
class FlowScaffold extends StatelessWidget {
  const FlowScaffold({
    super.key,
    required this.title,
    this.subtitle,
    required this.children,
    this.onBack,
    this.onMenu,
    this.bottomNavIndex,
    this.onBottomNavSelect,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;
  final VoidCallback? onBack;
  final VoidCallback? onMenu;
  final int? bottomNavIndex;
  final ValueChanged<int>? onBottomNavSelect;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: FlowHeader(
                title: title,
                subtitle: subtitle,
                onBack: onBack,
                onMenu: onMenu,
              ),
            ),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                children: children,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: bottomNavIndex == null
          ? null
          : AppBottomNavigation(
              selectedIndex: bottomNavIndex!,
              onSelect: onBottomNavSelect,
            ),
    );
  }
}

/// Encabezado con flecha de regreso, título, subtítulo y menú.
class FlowHeader extends StatelessWidget {
  const FlowHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.onBack,
    this.onMenu,
  });

  final String title;
  final String? subtitle;
  final VoidCallback? onBack;
  final VoidCallback? onMenu;

  void _showMenu(BuildContext context) {
    if (onMenu != null) {
      onMenu!();
      return;
    }
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Opciones del vuelo: próximamente.')),
      );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: Row(
        children: [
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onBack ?? () => Navigator.pop(context),
            child: const SizedBox(
              width: 22,
              height: 22,
              child: FigmaAsset('arrow_left', size: 22),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    subtitle!,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.28,
                    ),
                  ),
                ],
              ],
            ),
          ),
          GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => _showMenu(context),
            child: const SizedBox(
              width: 22,
              height: 22,
              child: FigmaAsset('ellipsis_vertical', size: 22),
            ),
          ),
        ],
      ),
    );
  }
}

/// Indicador de progreso de la reservación (Vuelo · Asiento · Pago).
class BookingProgress extends StatelessWidget {
  const BookingProgress({
    super.key,
    required this.active,
    this.labels = const ['Vuelo', 'Asiento', 'Confirmación'],
  });

  final int active;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < labels.length; index++) ...[
          if (index > 0) const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  height: 3,
                  decoration: BoxDecoration(
                    color: index <= active
                        ? LightColors.primary
                        : LightColors.navBorder,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  labels[index],
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: index <= active
                        ? LightColors.primary
                        : LightColors.muted,
                    fontSize: 11,
                    fontWeight: index == active
                        ? FontWeight.w700
                        : FontWeight.w400,
                    height: 1.28,
                  ),
                ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
