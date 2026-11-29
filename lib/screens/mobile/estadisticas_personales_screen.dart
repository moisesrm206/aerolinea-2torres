import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'home_cliente_screen.dart';
import 'mi_perfil_screen.dart';
import 'mis_vuelos_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Estadísticas personales · Tu año en el aire (Figma node 4:11683).
class EstadisticasPersonalesScreen extends StatefulWidget {
  const EstadisticasPersonalesScreen({super.key});

  @override
  State<EstadisticasPersonalesScreen> createState() =>
      _EstadisticasPersonalesScreenState();
}

class _EstadisticasPersonalesScreenState
    extends State<EstadisticasPersonalesScreen> {
  void _onBottomNav(int index) {
    if (index == 2) return;
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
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
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Tu año en el aire',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Valeria Morales · Estadísticas personales',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 12,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: LightColors.surface,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: LightColors.border),
                  ),
                  child: const Icon(
                    Icons.notifications_none,
                    size: 20,
                    color: LightColors.text,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Selector de período
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: LightColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: LightColors.border),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: const [
                      Icon(
                        Icons.calendar_month_outlined,
                        size: 18,
                        color: LightColors.primary,
                      ),
                      SizedBox(width: 8),
                      Text(
                        '1 ene – 31 oct 2026',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const Icon(
                    Icons.keyboard_arrow_down,
                    size: 20,
                    color: LightColors.muted,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Hero card: Resumen de vuelos
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF164C3B),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF235A46)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Vuelos realizados',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 13,
                          height: 1.28,
                        ),
                      ),
                      Icon(Icons.flight_takeoff, size: 22, color: Colors.white),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: const [
                      Text(
                        '12',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 44,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      SizedBox(width: 12),
                      Text(
                        'nuevas historias',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    '6 destinos. Mucho por recordar.',
                    style: TextStyle(
                      color: Color(0xFFC8E8D5),
                      fontSize: 12,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Grid 2x2: Indicadores clave
            Row(
              children: const [
                Expanded(
                  child: _StatMetricCard(
                    icon: Icons.alt_route,
                    value: '9,980',
                    label: 'Kilómetros recorridos',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatMetricCard(
                    icon: Icons.place_outlined,
                    value: '6',
                    label: 'Destinos visitados',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              children: const [
                Expanded(
                  child: _StatMetricCard(
                    icon: Icons.account_balance_wallet_outlined,
                    value: r'$48,600',
                    label: 'Gasto total · MXN',
                  ),
                ),
                SizedBox(width: 12),
                Expanded(
                  child: _StatMetricCard(
                    icon: Icons.confirmation_number_outlined,
                    value: r'$4,050',
                    label: 'Promedio por vuelo · MXN',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Tarjeta: Vuelos por mes (gráfico de barras)
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Vuelos por mes',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      Text(
                        '12 vuelos',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 11,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: const [
                      _MonthBar(count: 1, month: 'Ene', height: 31),
                      _MonthBar(count: 1, month: 'Feb', height: 31),
                      _MonthBar(count: 0, month: 'Mar', height: 3),
                      _MonthBar(count: 2, month: 'Abr', height: 62),
                      _MonthBar(count: 1, month: 'May', height: 31),
                      _MonthBar(count: 1, month: 'Jun', height: 31),
                      _MonthBar(count: 2, month: 'Jul', height: 62),
                      _MonthBar(count: 1, month: 'Ago', height: 31),
                      _MonthBar(count: 1, month: 'Sep', height: 31),
                      _MonthBar(
                        count: 2,
                        month: 'Oct',
                        height: 62,
                        isHighlight: true,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Tarjeta: Tus destinos frecuentes
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Tus destinos frecuentes',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      Text(
                        'Vuelos',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 11,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const _DestinationFrequencyRow(
                    city: 'Cancún',
                    flights: 4,
                    percentage: 1.0,
                  ),
                  const SizedBox(height: 12),
                  const _DestinationFrequencyRow(
                    city: 'Guadalajara',
                    flights: 3,
                    percentage: 0.75,
                  ),
                  const SizedBox(height: 12),
                  const _DestinationFrequencyRow(
                    city: 'Monterrey',
                    flights: 2,
                    percentage: 0.50,
                  ),
                  const SizedBox(height: 12),
                  const _DestinationFrequencyRow(
                    city: 'Puerto Vallarta',
                    flights: 1,
                    percentage: 0.25,
                  ),
                  const SizedBox(height: 12),
                  const _DestinationFrequencyRow(
                    city: 'Oaxaca',
                    flights: 1,
                    percentage: 0.25,
                  ),
                  const SizedBox(height: 12),
                  const _DestinationFrequencyRow(
                    city: 'Mérida',
                    flights: 1,
                    percentage: 0.25,
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Nota al pie
            const Text(
              'Solo vuelos realizados del período. Gasto con impuestos, sin reservas futuras ni canceladas. Distancias estimadas.',
              style: TextStyle(
                color: LightColors.muted,
                fontSize: 11,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 2,
        onSelect: _onBottomNav,
      ),
    );
  }
}

class _StatMetricCard extends StatelessWidget {
  const _StatMetricCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF235A46)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: LightColors.primary),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 25,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: LightColors.muted,
              fontSize: 12,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthBar extends StatelessWidget {
  const _MonthBar({
    required this.count,
    required this.month,
    required this.height,
    this.isHighlight = false,
  });

  final int count;
  final String month;
  final double height;
  final bool isHighlight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$count',
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 10,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 62,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 19,
                height: height,
                decoration: BoxDecoration(
                  color: isHighlight
                      ? const Color(0xFFC8E8D5)
                      : count == 0
                          ? const Color(0xFFD4E5D9)
                          : const Color(0xFFA4CFB5),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    topRight: Radius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          month,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 9,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}

class _DestinationFrequencyRow extends StatelessWidget {
  const _DestinationFrequencyRow({
    required this.city,
    required this.flights,
    required this.percentage,
  });

  final String city;
  final int flights;
  final double percentage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 105,
          child: Text(
            city,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 12,
              height: 1.28,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 7,
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2E8),
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percentage,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFC8E8D5),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 16,
          child: Text(
            '$flights',
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}
