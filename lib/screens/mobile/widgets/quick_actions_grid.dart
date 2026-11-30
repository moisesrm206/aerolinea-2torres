import 'package:aerolinea/controllers/home_cliente_controller.dart';
import 'package:aerolinea/styles/app_colors.dart';
import 'package:aerolinea/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home_cliente_screen.dart';
import '../mis_vuelos_screen.dart';

/// Grid de acciones rápidas del home del cliente.
class QuickActionsGrid extends StatelessWidget {
  const QuickActionsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeClienteController>();

    final acciones = [
      _Accion(
        icon: Icons.flight,
        label: 'Reservar vuelo',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
        ),
      ),
      _Accion(
        icon: Icons.login,
        label: 'Check-in',
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
        ),
      ),
      _Accion(
        icon: Icons.event,
        label: 'Mis reservaciones',
        onTap: controller.verMisReservas,
      ),
      _Accion(
        icon: Icons.qr_code,
        label: 'Pase de abordar',
        onTap: controller.verPaseAbordar,
      ),
      _Accion(icon: Icons.luggage, label: 'Equipaje', onTap: () {}),
      _Accion(icon: Icons.person, label: 'Perfil', onTap: () {}),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Acciones rápidas', style: AppTextStyles.titleMedium),
        const SizedBox(height: 12),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            childAspectRatio: 0.8,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
          ),
          itemCount: acciones.length,
          itemBuilder: (context, index) {
            return _AccionCard(accion: acciones[index]);
          },
        ),
      ],
    );
  }
}

class _Accion {
  final IconData icon;
  final String label;
  final VoidCallback onTap;

  _Accion({required this.icon, required this.label, required this.onTap});
}

class _AccionCard extends StatelessWidget {
  final _Accion accion;

  const _AccionCard({required this.accion});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: accion.onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppColors.surfaceLight,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primary.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(accion.icon, color: AppColors.primary, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              accion.label,
              textAlign: TextAlign.center,
              style: AppTextStyles.bodySmall.copyWith(
                fontWeight: FontWeight.w500,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
