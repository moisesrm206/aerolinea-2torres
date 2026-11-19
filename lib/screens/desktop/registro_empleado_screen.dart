import 'package:aerolinea/styles/app_colors.dart';
import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

/// Registro de empleado y turnos de escritorio.
/// Basado en los diseños Figma: Registro de empleado y turnos · Tema claro (72:816) y Tema oscuro (72:2188).
class RegistroEmpleadoScreen extends StatefulWidget {
  const RegistroEmpleadoScreen({super.key});

  @override
  State<RegistroEmpleadoScreen> createState() => _RegistroEmpleadoScreenState();
}

class _RegistroEmpleadoScreenState extends State<RegistroEmpleadoScreen> {
  final _nombreController = TextEditingController(text: 'Adriana Méndez');
  final _numeroEmpleadoController = TextEditingController(text: 'EMP-007');
  final _correoController = TextEditingController(text: 'adriana.mendez@2torres.com');
  String _cargo = 'Personal de tierra · Agente de check-in';
  String _baseEstado = 'MEX · Pendiente de activación';
  String _turno = '06:00–14:00 · Lunes a viernes';
  bool _isDark = false;

  @override
  void dispose() {
    _nombreController.dispose();
    _numeroEmpleadoController.dispose();
    _correoController.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
  }

  @override
  Widget build(BuildContext context) {
    final isDark = _isDark;
    final bg = isDark ? DarkColors.background : LightColors.background;
    final surface = isDark ? DarkColors.surface : LightColors.surface;
    final text = isDark ? DarkColors.text : LightColors.text;
    final muted = isDark ? DarkColors.muted : LightColors.muted;
    final border = isDark ? DarkColors.border : LightColors.border;
    final primary = isDark ? DarkColors.primary : LightColors.primary;

    return Scaffold(
      backgroundColor: bg,
      body: SafeArea(
        child: Column(
          children: [
            // Cabecera y navegación
            Container(
              padding: const EdgeInsets.fromLTRB(32, 28, 32, 0),
              color: bg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Registro de empleado y turnos',
                    style: TextStyle(
                      color: text,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Aera · Aerolíneas 2Torres / Centro de operaciones',
                    style: TextStyle(
                      color: muted,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Text(
                        'Inicio     Vuelos     Clientes     Reservaciones',
                        style: TextStyle(
                          color: muted,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '18 nov 2026 · Base MEX',
                        style: TextStyle(
                          color: muted,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            Expanded(
              child: Row(
                children: [
                  // Panel principal (izquierda, 864px)
                  Expanded(
                    flex: 2,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(32, 0, 12, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Alta de personal · Borrador',
                            style: TextStyle(
                              color: text,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 24),
                          _buildCampo('Nombre completo', _nombreController, isDark, surface, border, text, muted, primary),
                          const SizedBox(height: 24),
                          _buildCampo('Número de empleado', _numeroEmpleadoController, isDark, surface, border, text, muted, primary),
                          const SizedBox(height: 24),
                          _buildCampo('Correo corporativo', _correoController, isDark, surface, border, text, muted, primary),
                          const SizedBox(height: 24),
                          _buildDropdown('Cargo', _cargo, isDark, surface, border, text, muted, primary, [
                            'Personal de tierra · Agente de check-in',
                            'Piloto',
                            'Copiloto',
                            'TCP',
                            'Jefa de cabina',
                            'Personal de operaciones',
                          ], (v) => setState(() => _cargo = v!)),
                          const SizedBox(height: 24),
                          _buildDropdown('Base · Estado', _baseEstado, isDark, surface, border, text, muted, primary, [
                            'MEX · Pendiente de activación',
                            'MEX · Activo',
                            'CUN · Activo',
                            'GDL · Activo',
                            'MTY · Activo',
                          ], (v) => setState(() => _baseEstado = v!)),
                          const SizedBox(height: 24),
                          _buildDropdown('Turno · Días de trabajo', _turno, isDark, surface, border, text, muted, primary, [
                            '06:00–14:00 · Lunes a viernes',
                            '14:00–22:00 · Lunes a viernes',
                            '22:00–06:00 · Lunes a viernes',
                            '09:00–18:00 · Lunes a viernes',
                          ], (v) => setState(() => _turno = v!)),
                          const SizedBox(height: 32),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: FilledButton(
                              onPressed: () {},
                              style: FilledButton.styleFrom(
                                backgroundColor: primary,
                                foregroundColor: const Color(0xFF08252D),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: const Text(
                                'Guardar alta y enviar invitación',
                                style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  // Panel contextual (derecha, 488px)
                  Expanded(
                    flex: 1,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.fromLTRB(12, 0, 32, 32),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildPanelAccesoCargo(isDark, surface, text, muted, border, primary),
                          const SizedBox(height: 16),
                          _buildPanelEditarBaja(isDark, surface, text, muted, border, primary),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampo(String label, TextEditingController controller, bool isDark, Color surface, Color border, Color text, Color muted, Color primary) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: muted,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: surface,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            style: TextStyle(color: text, fontSize: 13),
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDropdown(String label, String valor, bool isDark, Color surface, Color border, Color text, Color muted, Color primary, List<String> items, ValueChanged<String?> onChanged) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: muted,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: surface,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: valor,
              isExpanded: true,
              style: TextStyle(color: text, fontSize: 13),
              dropdownColor: surface,
              items: items.map((item) => DropdownMenuItem(
                value: item,
                child: Text(item, style: TextStyle(fontSize: 13)),
              )).toList(),
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPanelAccesoCargo(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Acceso según cargo',
              style: TextStyle(
                color: text,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Rol: Empleado',
                        style: TextStyle(
                          color: text,
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'Ámbito: check-in y equipaje de vuelo',
                        style: TextStyle(
                          color: muted,
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F7FD).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  Icon(Icons.info_outline, size: 12, color: primary),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'La cuenta se activa tras validación administrativa',
                      style: TextStyle(
                        color: muted,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanelEditarBaja(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Editar / dar de baja',
              style: TextStyle(
                color: text,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _buildCampoSeleccion('Empleado seleccionado', 'Lucía Hernández · EMP-001', isDark, surface, border, text, muted, primary),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: primary,
                  side: BorderSide(color: primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Editar datos y turno',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  foregroundColor: muted,
                  side: BorderSide(color: border),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text(
                  'Revisar baja del empleado',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'La baja requiere confirmar reasignación de vuelos y turnos pendientes.',
              style: TextStyle(
                color: muted,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCampoSeleccion(String label, String valor, bool isDark, Color surface, Color border, Color text, Color muted, Color primary) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            color: muted,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 48,
          decoration: BoxDecoration(
            color: surface,
            border: Border.all(color: border),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  valor,
                  style: TextStyle(color: text, fontSize: 13),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
