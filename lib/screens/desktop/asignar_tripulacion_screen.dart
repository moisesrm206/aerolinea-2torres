import 'package:aerolinea/styles/app_colors.dart';
import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

/// Asignar aeronave y tripulación de escritorio.
/// Basado en los diseños Figma: Asignar aeronave y tripulación · Tema claro (72:808) y Tema oscuro (72:2098).
class AsignarTripulacionScreen extends StatefulWidget {
  const AsignarTripulacionScreen({super.key});

  @override
  State<AsignarTripulacionScreen> createState() => _AsignarTripulacionScreenState();
}

class _AsignarTripulacionScreenState extends State<AsignarTripulacionScreen> {
  bool _isDark = false;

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
                    'Asignar aeronave y tripulación',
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
                          // AE 204 · MEX → CUN
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: surface,
                              border: Border.all(color: border),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        'AE 204 · MEX → CUN',
                                        style: TextStyle(
                                          color: text,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  '18 nov 2026 · 10:30 → 13:45 · 120 pasajeros',
                                  style: TextStyle(
                                    color: muted,
                                    fontSize: 13,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                _buildCampo('Aeronave disponible', 'Airbus A320 · XA-AER · 180 asientos', isDark, surface, border, text, muted, primary),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.check_circle, size: 16, color: Colors.green),
                                      const SizedBox(width: 8),
                                      Expanded(
                                        child: Text(
                                          'Capacidad suficiente. Sin mantenimiento ni otro vuelo asignado.',
                                          style: TextStyle(
                                            color: Colors.green,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 24),
                          // Tripulación requerida
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: surface,
                              border: Border.all(color: border),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Tripulación requerida · 2 pilotos + 4 TCP',
                                  style: TextStyle(
                                    color: text,
                                    fontSize: 18,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                                const SizedBox(height: 16),
                                // Tabla de funciones
                                _buildTablaTripulacion(isDark, surface, text, muted, border, primary),
                                const SizedBox(height: 16),
                                Text(
                                  'Jornada prevista: 09:30–14:30, hora de base MEX.',
                                  style: TextStyle(
                                    color: muted,
                                    fontSize: 12,
                                  ),
                                ),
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
                                      'Validar y confirmar asignación',
                                      style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                    ),
                                  ),
                                ),
                              ],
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
                          _buildPanelConflictos(isDark, surface, text, muted, border, primary),
                          const SizedBox(height: 16),
                          _buildPanelResultadoEsperado(isDark, surface, text, muted, border, primary),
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

  Widget _buildCampo(String label, String valor, bool isDark, Color surface, Color border, Color text, Color muted, Color primary) {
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

  Widget _buildTablaTripulacion(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    final tripulacion = [
      {'funcion': 'Piloto', 'asignado': 'Diego Ramírez · EMP-002', 'disponible': 'Disponible'},
      {'funcion': 'Copiloto', 'asignado': 'Lucía Hernández · EMP-001', 'disponible': 'Disponible'},
      {'funcion': 'Cabina', 'asignado': 'Equipo 04 · 4 TCP', 'disponible': 'Disponible'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Encabezados
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              SizedBox(width: 156, child: Text('Función', style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600))),
              SizedBox(width: 376, child: Text('Asignación propuesta', style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600))),
              SizedBox(width: 210, child: Text('Disponibilidad', style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600))),
            ],
          ),
        ),
        Divider(height: 1, color: border),
        // Filas
        ...tripulacion.map((t) => _buildFilaTripulacion(t, isDark, surface, text, muted, border, primary)).toList(),
      ],
    );
  }

  Widget _buildFilaTripulacion(Map<String, String> t, bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      height: 64,
      decoration: BoxDecoration(
        color: surface,
        border: Border(bottom: BorderSide(color: border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 156,
              child: Text(
                t['funcion']!,
                style: TextStyle(
                  color: text,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            SizedBox(
              width: 376,
              child: Text(
                t['asignado']!,
                style: TextStyle(
                  color: text,
                  fontSize: 13,
                ),
              ),
            ),
            SizedBox(
              width: 210,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.green.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  t['disponible']!,
                  style: TextStyle(
                    color: Colors.green,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPanelConflictos(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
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
            Row(
              children: [
                Text(
                  'Control de conflictos',
                  style: TextStyle(
                    color: text,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const Spacer(),
                Text(
                  'Se verifica antes de guardar:',
                  style: TextStyle(
                    color: muted,
                    fontSize: 11,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              '• Capacidad y confiabilidad de la aeronave',
              style: TextStyle(
                color: muted,
                fontSize: 11,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 4),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.orange.withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, size: 12, color: Colors.orange),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      'Si existe un conflicto, la asignación se bloquea y se notifica al operador.',
                      style: TextStyle(
                        color: Colors.orange,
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

  Widget _buildPanelResultadoEsperado(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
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
              'Resultado esperado',
              style: TextStyle(
                color: text,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Se actualiza la agenda del personal y se habilita la carga de equipaje para el vuelo.',
              style: TextStyle(
                color: muted,
                fontSize: 11,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 20),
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
                  'Volver sin aplicar',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
