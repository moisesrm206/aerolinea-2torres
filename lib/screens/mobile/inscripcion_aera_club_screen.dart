import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'aera_club_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Inscripción a Aera Club (Figma node 72:10).
class InscripcionAeraClubScreen extends StatelessWidget {
  const InscripcionAeraClubScreen({
    super.key,
    this.name = 'Valeria Morales',
    this.email = 'valeria.morales@email.com',
    this.preferredSeat = 'Ventanilla',
    this.dietPreference = 'Vegetariana',
  });

  final String name;
  final String email;
  final String preferredSeat;
  final String dietPreference;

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
                        'Únete a Aera Club',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Un programa pensado para tus próximos viajes',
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

            // Card: Nivel Esencial
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Empieza en nivel Esencial',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Sin costo de inscripción. Acumula puntos en tus vuelos realizados y consulta tu progreso desde tu perfil.',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Card: Datos de membresía
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Datos de tu membresía',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _ReadonlyField(label: 'Titular', value: name),
                  const SizedBox(height: 12),
                  _ReadonlyField(label: 'Correo de la cuenta', value: email),
                  const SizedBox(height: 12),
                  _ReadonlyField(label: 'Asiento preferido', value: preferredSeat),
                  const SizedBox(height: 12),
                  _ReadonlyField(label: 'Preferencia de alimentos', value: dietPreference),
                  const SizedBox(height: 14),

                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2E9),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      children: const [
                        Icon(Icons.check_circle, size: 18, color: LightColors.primary),
                        SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            'Acepto las reglas del programa y el aviso de privacidad.',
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
                  const SizedBox(height: 8),
                  const Text(
                    'Consentimiento de inscripción seleccionado. Las promociones por correo son opcionales y están desactivadas.',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Card: Reglas claras
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Reglas claras',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 12),
                  Text(
                    '1 punto por \$10 MXN de tarifa base.\nPlata: 10,000 puntos · Oro: 20,000.\nVigencia de puntos: 24 meses.\nReglas de ejemplo para esta demostración.',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 14,
                      height: 1.5,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Acciones
            PrimaryActionButton(
              label: 'Activar mi membresía gratuita',
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const AeraClubScreen()),
                );
              },
            ),
            const SizedBox(height: 12),
            PrimaryActionButton(
              label: 'Ahora no',
              background: LightColors.surface,
              foreground: LightColors.text,
              onPressed: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 3),
    );
  }
}

class _ReadonlyField extends StatelessWidget {
  const _ReadonlyField({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
          decoration: BoxDecoration(
            color: LightColors.background,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: LightColors.border),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
