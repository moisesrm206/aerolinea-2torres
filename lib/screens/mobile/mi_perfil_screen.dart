import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'aera_club_screen.dart';
import 'estadisticas_personales_screen.dart';
import 'facturacion_screen.dart';
import 'home_cliente_screen.dart';
import 'mis_vuelos_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Mi perfil y documentos (Figma node 72:2).
class MiPerfilScreen extends StatefulWidget {
  const MiPerfilScreen({
    super.key,
    this.name = 'Valeria Morales',
    this.email = 'valeria.morales@email.com',
    this.phone = '+52 55 1234 5678',
    this.passport = 'G12345678',
    this.issuingCountry = 'México',
    this.passportExpiration = '12 abr 2030',
    this.preferredSeat = 'Ventanilla',
    this.dietPreference = 'Vegetariana',
    this.customerId = 'CL-001',
  });

  final String name;
  final String email;
  final String phone;
  final String passport;
  final String issuingCountry;
  final String passportExpiration;
  final String preferredSeat;
  final String dietPreference;
  final String customerId;

  @override
  State<MiPerfilScreen> createState() => _MiPerfilScreenState();
}

class _MiPerfilScreenState extends State<MiPerfilScreen> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late TextEditingController _phoneController;
  late TextEditingController _passportController;
  late TextEditingController _countryController;
  late TextEditingController _expirationController;
  late TextEditingController _seatController;
  late TextEditingController _dietController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.name);
    _emailController = TextEditingController(text: widget.email);
    _phoneController = TextEditingController(text: widget.phone);
    _passportController = TextEditingController(text: widget.passport);
    _countryController = TextEditingController(text: widget.issuingCountry);
    _expirationController = TextEditingController(text: widget.passportExpiration);
    _seatController = TextEditingController(text: widget.preferredSeat);
    _dietController = TextEditingController(text: widget.dietPreference);
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passportController.dispose();
    _countryController.dispose();
    _expirationController.dispose();
    _seatController.dispose();
    _dietController.dispose();
    super.dispose();
  }

  void _onBottomNav(int index) {
    if (index == 3) return;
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
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        'Mi perfil',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Tus datos, listos para el próximo viaje',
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

            // Card: Datos de contacto
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.name,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Cuenta de cliente · ${widget.customerId}',
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),

                  _ProfileInputField(label: 'Nombre completo', controller: _nameController),
                  const SizedBox(height: 12),
                  _ProfileInputField(label: 'Correo electrónico', controller: _emailController),
                  const SizedBox(height: 12),
                  _ProfileInputField(label: 'Teléfono', controller: _phoneController),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Card: Documento de viaje
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Documento de viaje',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _ProfileInputField(label: 'Pasaporte', controller: _passportController),
                  const SizedBox(height: 12),
                  _ProfileInputField(label: 'País emisor', controller: _countryController),
                  const SizedBox(height: 12),
                  _ProfileInputField(label: 'Vencimiento', controller: _expirationController),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Card: Tus preferencias
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tus preferencias',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _ProfileInputField(label: 'Asiento preferido', controller: _seatController),
                  const SizedBox(height: 12),
                  _ProfileInputField(label: 'Preferencia de alimentos', controller: _dietController),
                  const SizedBox(height: 16),

                  // Enlace a Aera Club
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const AeraClubScreen()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Aera Club · Ver mis puntos y beneficios',
                          style: TextStyle(
                            color: LightColors.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            height: 1.4,
                          ),
                        ),
                        Icon(Icons.chevron_right, size: 20, color: LightColors.primary),
                      ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Divider(color: LightColors.border, height: 1),
                  const SizedBox(height: 14),

                  // Enlace a Facturación
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => const FacturacionScreen()),
                      );
                    },
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Facturación · Solicitar o consultar facturas',
                          style: TextStyle(
                            color: LightColors.primary,
                            fontSize: 14,
                            fontWeight: FontWeight.w700,
                            height: 1.4,
                          ),
                        ),
                        Icon(Icons.chevron_right, size: 20, color: LightColors.primary),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Acciones
            PrimaryActionButton(
              label: 'Guardar cambios',
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Cambios guardados correctamente.'),
                    backgroundColor: LightColors.primary,
                  ),
                );
              },
            ),
            const SizedBox(height: 12),
            PrimaryActionButton(
              label: 'Cerrar sesión',
              background: LightColors.surface,
              foreground: LightColors.text,
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Sesión cerrada para el demo.'),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 3,
        onSelect: _onBottomNav,
      ),
    );
  }
}

class _ProfileInputField extends StatelessWidget {
  const _ProfileInputField({
    required this.label,
    required this.controller,
  });

  final String label;
  final TextEditingController controller;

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
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: LightColors.background,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: LightColors.border),
          ),
          child: TextField(
            controller: controller,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 14,
              height: 1.4,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(vertical: 13),
            ),
          ),
        ),
      ],
    );
  }
}
