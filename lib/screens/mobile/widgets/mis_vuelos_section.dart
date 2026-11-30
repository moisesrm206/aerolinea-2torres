import 'package:aerolinea/controllers/home_cliente_controller.dart';
import 'package:aerolinea/styles/app_button_styles.dart';
import 'package:aerolinea/styles/app_text_styles.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../home_cliente_screen.dart';
import 'vuelo_card.dart';

/// Sección de mis vuelos próximos del home del cliente.
class MisVuelosSection extends StatelessWidget {
  const MisVuelosSection({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<HomeClienteController>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Mis vuelos próximos', style: AppTextStyles.titleMedium),
            TextButton(
              onPressed: controller.verMisReservas,
              child: const Text('Ver todos'),
            ),
          ],
        ),
        const SizedBox(height: 12),

        // TODO: Reemplazar estos datos mock con los reales del controlador / servicio
        VueloCard(
          numeroVuelo: '2T-104',
          origen: 'CDMX',
          destino: 'Cancún',
          fecha: '18 nov 2026',
          hora: '08:30',
          estado: 'Confirmado',
        ),
        VueloCard(
          numeroVuelo: '2T-218',
          origen: 'Cancún',
          destino: 'CDMX',
          fecha: '25 nov 2026',
          hora: '14:15',
          estado: 'A tiempo',
        ),

        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
            ),
            style: AppButtonStyles.elevatedSecondary,
            child: const Text('Reservar nuevo vuelo'),
          ),
        ),
      ],
    );
  }
}
