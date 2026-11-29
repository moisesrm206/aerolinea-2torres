import 'package:flutter/material.dart';

import '../../../styles/light/light_colors.dart';
import '../../../widgets/figma_asset.dart';

/// Navegación inferior compartida por todas las pantallas móviles.
///
/// Replica el frame de Figma: cuatro destinos de 83 px, indicador de 60 × 30
/// para el icono activo y etiqueta de 11 px.
class AppBottomNavigation extends StatelessWidget {
  const AppBottomNavigation({
    super.key,
    required this.selectedIndex,
    this.onSelect,
  });

  final int selectedIndex;
  final ValueChanged<int>? onSelect;

  static const _items = [
    (icon: 'home', label: 'Inicio'),
    (icon: 'tickets_plane', label: 'Mis vuelos'),
    (icon: 'chart', label: 'Actividad'),
    (icon: 'user_round_nav', label: 'Perfil'),
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        height: 80,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: const BoxDecoration(
          color: LightColors.navSurface,
          border: Border(top: BorderSide(color: LightColors.navBorder)),
        ),
        child: LayoutBuilder(
          builder: (context, constraints) {
            // En el frame cada destino mide 83 px y los espacios restantes se
            // reparten con space-between. En pantallas angostas se reduce el
            // ancho para evitar desbordes.
            final itemWidth = (constraints.maxWidth / 4)
                .clamp(0.0, 83.0)
                .toDouble();
            return Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                for (var index = 0; index < _items.length; index++)
                  SizedBox(
                    width: itemWidth,
                    child: _NavigationItem(
                      icon: _items[index].icon,
                      label: _items[index].label,
                      selected: index == selectedIndex,
                      onTap: onSelect == null ? null : () => onSelect!(index),
                    ),
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _NavigationItem extends StatelessWidget {
  const _NavigationItem({
    required this.icon,
    required this.label,
    required this.selected,
    this.onTap,
  });

  final String icon;
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 30,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected ? LightColors.navIndicator : Colors.transparent,
              borderRadius: BorderRadius.circular(100),
            ),
            child: FigmaAsset(
              icon,
              size: 21,
              color: selected ? LightColors.primary : LightColors.muted,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            maxLines: 1,
            style: TextStyle(
              color: selected ? LightColors.primary : LightColors.muted,
              fontSize: 11,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}
