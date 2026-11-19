import 'package:aerolinea/styles/app_colors.dart';
import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

/// Crear o modificar horario de vuelo de escritorio.
/// Basado en los diseños Figma: Crear o modificar horario · Tema claro (72:804) y Tema oscuro (72:2042).
class CrearHorarioScreen extends StatefulWidget {
  const CrearHorarioScreen({super.key});

  @override
  State<CrearHorarioScreen> createState() => _CrearHorarioScreenState();
}

class _CrearHorarioScreenState extends State<CrearHorarioScreen> {
  final _numeroVueloController = TextEditingController(text: 'AE 502');
  final _origenDestinoController = TextEditingController(text: 'Ciudad de México (MEX) → Oaxaca (OAX)');
  final _salidaController = TextEditingController(text: '19 nov 2026 · 16:00 · America/Mexico_City');
  final _llegadaController = TextEditingController(text: '19 nov 2026 · 17:10 · America/Mexico_City');
  String _estadoInicial = 'Programado';
  final _terminalPuertaController = TextEditingController(text: '2 · 18');
  bool _isDark = false;
  bool _modoCrear = true;

  @override
  void dispose() {
    _numeroVueloController.dispose();
    _origenDestinoController.dispose();
    _salidaController.dispose();
    _llegadaController.dispose();
    _terminalPuertaController.dispose();
    super.dispose();
  }

  void _toggleTheme() {
    setState(() => _isDark = !_isDark);
  }

  void _toggleModo() {
    setState(() => _modoCrear = !_modoCrear);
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
                    _modoCrear ? 'Crear horario' : 'Modificar horario',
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
                            'Datos del horario · Modo: ${_modoCrear ? 'crear' : 'editar'}',
                            style: TextStyle(
                              color: text,
                              fontSize: 20,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 24),
                          _buildCampo('Número de vuelo', _numeroVueloController, isDark, surface, border, text, muted, primary),
                          const SizedBox(height: 24),
                          _buildCampo('Origen → Destino', _origenDestinoController, isDark, surface, border, text, muted, primary),
                          const SizedBox(height: 24),
                          _buildCampo('Salida local · Zona horaria', _salidaController, isDark, surface, border, text, muted, primary),
                          const SizedBox(height: 24),
                          _buildCampo('Llegada local · Zona horaria', _llegadaController, isDark, surface, border, text, muted, primary),
                          const SizedBox(height: 24),
                          _buildCampoEstado('Estado inicial', _estadoInicial, isDark, surface, border, text, muted, primary, (v) => setState(() => _estadoInicial = v!)),
                          const SizedBox(height: 24),
                          _buildCampo('Terminal · Puerta', _terminalPuertaController, isDark, surface, border, text, muted, primary),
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
                              child: Text(
                                _modoCrear ? 'Validar y crear horario' : 'Guardar cambios de horario',
                                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ),
                          const SizedBox(height: 12),
                          SizedBox(
                            width: double.infinity,
                            height: 50,
                            child: OutlinedButton(
                              onPressed: _toggleModo,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: muted,
                                side: BorderSide(color: border),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              child: Text(
                                _modoCrear ? 'Volver sin guardar' : 'Volver al modo crear',
                                style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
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
                          if (_modoCrear) ...[
                            _buildPanelValidacion(isDark, surface, text, muted, border, primary),
                            const SizedBox(height: 16),
                          ],
                          _buildPanelModificarHorario(isDark, surface, text, muted, border, primary),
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

  Widget _buildCampoEstado(String label, String valor, bool isDark, Color surface, Color border, Color text, Color muted, Color primary, ValueChanged<String?> onChanged) {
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
              items: const [
                DropdownMenuItem(value: 'Programado', child: Text('Programado', style: TextStyle(fontSize: 13))),
                DropdownMenuItem(value: 'Retrasado', child: Text('Retrasado', style: TextStyle(fontSize: 13))),
                DropdownMenuItem(value: 'Cancelado', child: Text('Cancelado', style: TextStyle(fontSize: 13))),
                DropdownMenuItem(value: 'Salido', child: Text('Salido', style: TextStyle(fontSize: 13))),
                DropdownMenuItem(value: 'Llegado', child: Text('Llegado', style: TextStyle(fontSize: 13))),
              ],
              onChanged: onChanged,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPanelValidacion(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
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
              'Validación del horario',
              style: TextStyle(
                color: text,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Duración prevista: 1 h 10 min\nNúmero de vuelo disponible',
              style: TextStyle(
                color: muted,
                fontSize: 13,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F7FD).withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                'No se permite guardar si hay campos obligatorios vacíos o si hay conflicto de horario.',
                style: TextStyle(
                  color: muted,
                  fontSize: 11,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanelModificarHorario(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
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
              'Modificar un horario existente',
              style: TextStyle(
                color: text,
                fontSize: 18,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            _buildCampo('Horario seleccionado', TextEditingController(text: 'AE 204 · 18 nov · 10:30 → 13:45'), isDark, surface, border, text, muted, primary),
            const SizedBox(height: 16),
            _buildCampo('Motivo de modificación', TextEditingController(text: 'Ajuste operativo'), isDark, surface, border, text, muted, primary),
            const SizedBox(height: 20),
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
                  'Guardar cambios de horario',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Antes de aplicar cambios se revisan recursos, reseñas de tripulación y disponibilidad de aeronave.',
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
}
