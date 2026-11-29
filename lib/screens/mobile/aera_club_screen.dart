import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'home_cliente_screen.dart';
import 'mi_perfil_screen.dart';
import 'mis_vuelos_screen.dart';
import 'estadisticas_personales_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Aera Club · Viajero frecuente (Figma node 72:6).
class AeraClubScreen extends StatelessWidget {
  const AeraClubScreen({
    super.key,
    this.memberName = 'Valeria',
    this.tier = 'Nivel Plata',
    this.points = '12,480',
    this.memberId = 'AC-001204',
    this.targetPoints = '20,000',
    this.progress = 0.624,
  });

  final String memberName;
  final String tier;
  final String points;
  final String memberId;
  final String targetPoints;
  final double progress;

  void _onBottomNav(BuildContext context, int index) {
    if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MiPerfilScreen()),
      );
    } else if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EstadisticasPersonalesScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          children: [
            // Cabecera móvil
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const FigmaAsset('arrow_left', size: 22, color: LightColors.text),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Aera Club',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Cada viaje te lleva más lejos',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 12,
                          height: 1.4,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            // Card: Nivel y puntos
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$memberName · $tier',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    points,
                    style: const TextStyle(
                      color: LightColors.primary,
                      fontSize: 40,
                      fontWeight: FontWeight.w700,
                      height: 1.2,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'puntos disponibles · Socia $memberId',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),

                  // Barra de progreso a Oro
                  Container(
                    height: 8,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2E9),
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: FractionallySizedBox(
                      alignment: Alignment.centerLeft,
                      widthFactor: progress,
                      child: Container(
                        decoration: BoxDecoration(
                          color: LightColors.primary,
                          borderRadius: BorderRadius.circular(4),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '$points / $targetPoints puntos para nivel Oro',
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Card: Beneficios de tu nivel
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Beneficios de tu nivel',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '• Acumulación: 1 punto por cada \$10 MXN de tarifa base.\n• Preferencias de asiento guardadas.\n• Acceso anticipado a promociones.',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2E9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'Programa propuesto para el proyecto. Puntos acreditados solo después de volar.',
                      style: TextStyle(
                        color: LightColors.primary,
                        fontSize: 12,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Card: Últimos movimientos
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Últimos movimientos',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _MovementItem(dateAndRoute: '24 oct · Monterrey', points: '+298 puntos'),
                  const SizedBox(height: 12),
                  _MovementItem(dateAndRoute: '08 oct · Cancún', points: '+312 puntos'),
                  const SizedBox(height: 14),
                  const Text(
                    'Reglas: canje desde 5,000 puntos; 100 puntos = \$10 MXN. Vigencia: 24 meses desde su emisión. Sin puntos por impuestos ni cancelaciones.',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Acciones
            PrimaryActionButton(
              label: 'Explorar canje de puntos',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Catálogo de canje disponible próximamente.'),
                    backgroundColor: LightColors.primary,
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            PrimaryActionButton(
              label: 'Ver preferencias',
              background: LightColors.surface,
              foreground: LightColors.text,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 3,
        onSelect: (idx) => _onBottomNav(context, idx),
      ),
    );
  }
}

class _MovementItem extends StatelessWidget {
  const _MovementItem({required this.dateAndRoute, required this.points});

  final String dateAndRoute;
  final String points;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          dateAndRoute,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          points,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
