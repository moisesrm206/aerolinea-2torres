import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'check_in_screen.dart';
import 'detalle_reserva_cancelada_screen.dart';
import 'home_cliente_screen.dart';
import 'estadisticas_personales_screen.dart';
import 'mi_perfil_screen.dart';
import 'pase_de_abordar_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla principal: Mis vuelos (Figma node 4:11411).
class MisVuelosScreen extends StatefulWidget {
  const MisVuelosScreen({super.key});

  @override
  State<MisVuelosScreen> createState() => _MisVuelosScreenState();
}

class _MisVuelosScreenState extends State<MisVuelosScreen> {
  int _tabIndex = 0; // 0: Próximos, 1: Historial

  void _onBottomNav(int index) {
    if (index == 1) return;
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EstadisticasPersonalesScreen()),
      );
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MiPerfilScreen()),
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
            // Encabezado
            SizedBox(
              height: 66,
              child: Row(
                children: [
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'Mis vuelos',
                          style: TextStyle(
                            color: LightColors.text,
                            fontSize: 22,
                            fontWeight: FontWeight.w700,
                            height: 1.28,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Cada viaje, en un solo lugar',
                          style: TextStyle(
                            color: LightColors.muted,
                            fontSize: 12,
                            height: 1.28,
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      ScaffoldMessenger.of(context)
                        ..hideCurrentSnackBar()
                        ..showSnackBar(
                          const SnackBar(content: Text('Sin notificaciones nuevas.')),
                        );
                    },
                    child: const FigmaAsset('bell', size: 22, color: LightColors.text),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // Tabs Próximos / Historial
            Container(
              decoration: const BoxDecoration(
                border: Border(bottom: BorderSide(color: LightColors.navBorder)),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => setState(() => _tabIndex = 0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Próximos · 1',
                          style: TextStyle(
                            color: _tabIndex == 0 ? LightColors.primary : LightColors.muted,
                            fontSize: 15,
                            fontWeight: _tabIndex == 0 ? FontWeight.w700 : FontWeight.w400,
                            height: 1.28,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 3,
                          width: 100,
                          color: _tabIndex == 0 ? LightColors.accent : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 24),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => setState(() => _tabIndex = 1),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Historial · 12',
                          style: TextStyle(
                            color: _tabIndex == 1 ? LightColors.primary : LightColors.muted,
                            fontSize: 15,
                            fontWeight: _tabIndex == 1 ? FontWeight.w700 : FontWeight.w400,
                            height: 1.28,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          height: 3,
                          width: 100,
                          color: _tabIndex == 1 ? LightColors.accent : Colors.transparent,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tarjeta de Próximo viaje
            BorderCard(
              padding: EdgeInsets.zero,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Imagen de destino con badge
                    Stack(
                      children: [
                        Image.asset(
                          'lib/assets/figma/cancun.png',
                          height: 117,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => Container(
                            height: 117,
                            color: LightColors.accent,
                          ),
                        ),
                        Positioned(
                          left: 16,
                          bottom: 16,
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Text(
                              'Documentación lista',
                              style: TextStyle(
                                color: LightColors.primary,
                                fontSize: 11,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Row(
                            children: const [
                              Expanded(
                                child: Text(
                                  '18 nov 2026 · AE 204',
                                  style: TextStyle(
                                    color: LightColors.text,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w500,
                                    height: 1.28,
                                  ),
                                ),
                              ),
                              Text(
                                'A7K9Q2',
                                style: TextStyle(
                                  color: LightColors.primary,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w700,
                                  height: 1.28,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 14),
                          // Itinerario
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: const [
                                  Text(
                                    '10:30',
                                    style: TextStyle(
                                      color: LightColors.text,
                                      fontSize: 23,
                                      fontWeight: FontWeight.w700,
                                      height: 1.28,
                                    ),
                                  ),
                                  Text(
                                    'MEX',
                                    style: TextStyle(
                                      color: LightColors.text,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      height: 1.28,
                                    ),
                                  ),
                                  Text(
                                    'Ciudad de México',
                                    style: TextStyle(
                                      color: LightColors.muted,
                                      fontSize: 11,
                                      height: 1.28,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                children: [
                                  const Text(
                                    '2 h 15 min',
                                    style: TextStyle(
                                      color: LightColors.muted,
                                      fontSize: 11,
                                      height: 1.28,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Container(width: 24, height: 1, color: LightColors.navBorder),
                                      const SizedBox(width: 4),
                                      const FigmaAsset('plane', size: 18),
                                      const SizedBox(width: 4),
                                      Container(width: 24, height: 1, color: LightColors.navBorder),
                                    ],
                                  ),
                                  const SizedBox(height: 6),
                                  const Text(
                                    'Directo',
                                    style: TextStyle(
                                      color: LightColors.primary,
                                      fontSize: 11,
                                      height: 1.28,
                                    ),
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: const [
                                  Text(
                                    '13:45',
                                    style: TextStyle(
                                      color: LightColors.text,
                                      fontSize: 23,
                                      fontWeight: FontWeight.w700,
                                      height: 1.28,
                                    ),
                                  ),
                                  Text(
                                    'CUN',
                                    style: TextStyle(
                                      color: LightColors.text,
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      height: 1.28,
                                    ),
                                  ),
                                  Text(
                                    'Cancún',
                                    style: TextStyle(
                                      color: LightColors.muted,
                                      fontSize: 11,
                                      height: 1.28,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          const Divider(height: 1, color: LightColors.navBorder),
                          const SizedBox(height: 16),
                          // Pasajero y check-in enlace
                          GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(builder: (_) => const CheckInScreen()),
                              );
                            },
                            child: Row(
                              children: const [
                                Expanded(
                                  child: Text(
                                    'Valeria Morales · Asiento 12A',
                                    style: TextStyle(
                                      color: LightColors.muted,
                                      fontSize: 12,
                                      height: 1.28,
                                    ),
                                  ),
                                ),
                                FigmaAsset('arrow_right', size: 18, color: LightColors.muted),
                              ],
                            ),
                          ),
                          const SizedBox(height: 16),
                          PrimaryActionButton(
                            label: 'Ver pase de abordar',
                            icon: 'scan_line',
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const PaseDeAbordarScreen(),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Encabezado de historial
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Tus últimos viajes',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () => setState(() => _tabIndex = 1),
                  child: const Text(
                    'Ver historial',
                    style: TextStyle(
                      color: LightColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Tarjeta de viajes realizados
            BorderCard(
              child: Column(
                children: const [
                  _PastFlightItem(
                    city: 'Monterrey',
                    routeInfo: '24 oct 2026 · MEX → MTY',
                    price: '\$3,980',
                  ),
                  Divider(height: 24, color: LightColors.navBorder),
                  _PastFlightItem(
                    city: 'Cancún',
                    routeInfo: '08 oct 2026 · MEX → CUN',
                    price: '\$4,120',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Reserva cancelada
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => const DetalleReservaCanceladaScreen(),
                  ),
                );
              },
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: LightColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: LightColors.borderStrong),
                ),
                child: Row(
                  children: [
                    const FigmaAsset('x', size: 20, color: LightColors.dangerText),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Guadalajara · 22 nov 2026',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              height: 1.28,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'B4R8N6 · Cancelada · Ver detalle',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 11,
                              height: 1.28,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const FigmaAsset('arrow_right', size: 18, color: LightColors.muted),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 1,
        onSelect: _onBottomNav,
      ),
    );
  }
}

class _PastFlightItem extends StatelessWidget {
  const _PastFlightItem({
    required this.city,
    required this.routeInfo,
    required this.price,
  });

  final String city;
  final String routeInfo;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: LightColors.navIndicator,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: LightColors.borderStrong),
          ),
          child: const FigmaAsset('plane_landing', size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                city,
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                routeInfo,
                style: const TextStyle(
                  color: LightColors.muted,
                  fontSize: 11,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              price,
              style: const TextStyle(
                color: LightColors.text,
                fontSize: 13,
                fontWeight: FontWeight.w600,
                height: 1.28,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Realizado',
              style: TextStyle(
                color: LightColors.primary,
                fontSize: 10,
                height: 1.28,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
