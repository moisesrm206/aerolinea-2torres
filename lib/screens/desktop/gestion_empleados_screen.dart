import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

class GestionEmpleadosScreen extends StatefulWidget {
  const GestionEmpleadosScreen({super.key});

  @override
  State<GestionEmpleadosScreen> createState() => _GestionEmpleadosScreenState();
}

class _GestionEmpleadosScreenState extends State<GestionEmpleadosScreen> {
  String _selectedCargo = 'Todos los cargos';
  bool _isDark = false;
  int _selectedTab = 1;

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
            Container(
              padding: const EdgeInsets.fromLTRB(32, 24, 32, 0),
              color: bg,
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Gestión de empleados',
                          style: TextStyle(color: text, fontSize: 28, fontWeight: FontWeight.w700),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Aerolíneas 2Torres · Centro de operaciones',
                          style: TextStyle(color: muted, fontSize: 14),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    decoration: BoxDecoration(
                      color: surface,
                      border: Border.all(color: border),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.calendar_today, size: 16, color: primary),
                        const SizedBox(width: 8),
                        Text(
                          'Hoy, 18 nov 2026',
                          style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w600),
                        ),
                        const SizedBox(width: 8),
                        Icon(Icons.keyboard_arrow_down, size: 16, color: primary),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.admin_panel_settings, size: 18),
                    label: const Text('Administración'),
                    style: FilledButton.styleFrom(
                      backgroundColor: primary,
                      foregroundColor: const Color(0xFF08252D),
                      minimumSize: const Size(206, 48),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 32),
              color: bg,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _navTab('Vuelos', _selectedTab == 0, primary, muted, () => setState(() => _selectedTab = 0)),
                      _navTab('Empleados', _selectedTab == 1, primary, muted, () => setState(() => _selectedTab = 1)),
                    ],
                  ),
                  Divider(height: 1, color: border),
                  const SizedBox(height: 8),
                  Text(
                    'Seguimiento de jornadas y asignaciones',
                    style: TextStyle(color: muted, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        _resumenCard('Empleados', '6', 'Tripulación registrada', isDark, surface, text, muted, border, primary),
                        const SizedBox(width: 16),
                        _resumenCard('Con vuelo asignado', '4', 'Personal con vuelos para hoy', isDark, surface, text, muted, border, primary),
                        const SizedBox(width: 16),
                        _resumenCard('Sin asignar', '2', 'Disponibles para una asignación', isDark, surface, text, muted, border, primary),
                      ],
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 792,
                      decoration: BoxDecoration(
                        color: surface,
                        border: Border.all(color: border),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      'Personal · 6',
                                      style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w700),
                                    ),
                                    const Spacer(),
                                    Text(
                                      'Selecciona un empleado para revisar y gestionar sus vuelos.',
                                      style: TextStyle(color: muted, fontSize: 12),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 24),
                                Row(
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: _searchField('Buscar nombre o n.º de empleado', isDark, surface, border, text, muted, primary),
                                    ),
                                    const SizedBox(width: 16),
                                    SizedBox(
                                      width: 274,
                                      child: _dropdown('Todos los cargos', _selectedCargo, isDark, surface, border, text, muted, primary, (v) => setState(() => _selectedCargo = v!)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Divider(height: 1, color: border),
                          Padding(
                            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                            child: Row(
                              children: [
                                SizedBox(width: 224, child: Text('Empleado', style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600))),
                                SizedBox(width: 108, child: Text('Vuelo de hoy', style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600))),
                                SizedBox(width: 122, child: Text('Jornada', style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600))),
                                SizedBox(width: 108, child: Text('Estado', style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600))),
                              ],
                            ),
                          ),
                          Divider(height: 1, color: border),
                          ..._empleados.map((e) => _filaEmpleado(e, isDark, surface, text, muted, border, primary)).toList(),
                          const SizedBox(height: 16),
                          Padding(
                            padding: const EdgeInsets.all(20),
                            child: Row(
                              children: [
                                Text(
                                  'Mostrando 6 de 6 empleados',
                                  style: TextStyle(color: muted, fontSize: 12),
                                ),
                                const Spacer(),
                                Text(
                                  'Jornadas en hora de la base MEX',
                                  style: TextStyle(color: muted, fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 560,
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
                                Expanded(
                                  child: Text(
                                    'Lucía Hernández',
                                    style: TextStyle(color: text, fontSize: 20, fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                                  decoration: BoxDecoration(
                                    color: primary.withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(
                                    'Asignada',
                                    style: TextStyle(color: primary, fontSize: 12, fontWeight: FontWeight.w700),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'EMP-001 · Copiloto · Base MEX',
                              style: TextStyle(color: muted, fontSize: 13),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Semana del 16 al 22 de noviembre',
                              style: TextStyle(color: muted, fontSize: 12),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                for (final dia in ['Lun 16', 'Mar 17', 'Mié 18', 'Jue 19', 'Vie 20', 'Sáb 21', 'Dom 22'])
                                  _diaSemana(dia, dia == 'Mié 18', isDark, surface, border, text, muted, primary),
                              ],
                            ),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Mié 18 · Jornada 09:30–14:30',
                                    style: TextStyle(color: text, fontSize: 13, fontWeight: FontWeight.w600),
                                  ),
                                ),
                                Text(
                                  '1 vuelo · 2 h 15 min',
                                  style: TextStyle(color: muted, fontSize: 13),
                                ),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF1F3339) : const Color(0xFFF5FAF7),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: border),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'Vuelo asignado · AE 204',
                                          style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w700),
                                        ),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(
                                          color: primary.withValues(alpha: 0.1),
                                          borderRadius: BorderRadius.circular(4),
                                        ),
                                        child: Text(
                                          'Programado',
                                          style: TextStyle(color: primary, fontSize: 10, fontWeight: FontWeight.w700),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    'MEX → CUN',
                                    style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.bold),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    '10:30 → 13:45',
                                    style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w600),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Ciudad de México · Cancún',
                                    style: TextStyle(color: muted, fontSize: 12),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Horas locales de cada aeropuerto',
                                    style: TextStyle(color: muted, fontSize: 10),
                                  ),
                                  const SizedBox(height: 12),
                                  SizedBox(
                                    width: 176,
                                    height: 34,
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
                                        'Quitar del vuelo',
                                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              'Nueva asignación',
                              style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              'Jue 19 nov 2026 · Selecciona un vuelo disponible',
                              style: TextStyle(color: muted, fontSize: 12),
                            ),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isDark ? const Color(0xFF1F3339) : const Color(0xFFF5FAF7),
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(color: border),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(
                                          'AE 205 · CUN → MEX',
                                          style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      Icon(Icons.keyboard_arrow_down, size: 16, color: primary),
                                    ],
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '10:00 → 11:15 · Copiloto disponible',
                                    style: TextStyle(color: muted, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(height: 12),
                            Text(
                              'Sin cruce de horarios para la fecha seleccionada.',
                              style: TextStyle(color: muted, fontSize: 12),
                            ),
                            const SizedBox(height: 16),
                            SizedBox(
                              width: double.infinity,
                              height: 44,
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
                                  'Asignar a vuelo',
                                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'La asignación se agregará a la agenda del 19 nov.',
                              style: TextStyle(color: muted, fontSize: 11),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _navTab(String label, bool selected, Color primary, Color muted, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(
          label,
          style: TextStyle(
            color: selected ? primary : muted,
            fontSize: 14,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ),
    );
  }

  Widget _resumenCard(String titulo, String valor, String desc, bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Expanded(
      child: Container(
        height: 88,
        decoration: BoxDecoration(
          color: surface,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(valor, style: TextStyle(color: text, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(titulo, style: TextStyle(color: muted, fontSize: 14)),
              const SizedBox(height: 2),
              Text(desc, style: TextStyle(color: muted, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _searchField(String hint, bool isDark, Color surface, Color border, Color text, Color muted, Color primary) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: TextField(
        style: TextStyle(color: text, fontSize: 13),
        decoration: InputDecoration(
          hintText: hint,
          hintStyle: TextStyle(color: muted, fontSize: 13),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          prefixIcon: Icon(Icons.search, size: 18, color: primary),
        ),
      ),
    );
  }

  Widget _dropdown(String label, String value, bool isDark, Color surface, Color border, Color text, Color muted, Color primary, ValueChanged<String?> onChanged) {
    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          style: TextStyle(color: text, fontSize: 13),
          dropdownColor: surface,
          items: const [
            DropdownMenuItem(value: 'Todos los cargos', child: Text('Todos los cargos', style: TextStyle(fontSize: 13))),
            DropdownMenuItem(value: 'Piloto', child: Text('Piloto', style: TextStyle(fontSize: 13))),
            DropdownMenuItem(value: 'Copiloto', child: Text('Copiloto', style: TextStyle(fontSize: 13))),
            DropdownMenuItem(value: 'TCP', child: Text('TCP', style: TextStyle(fontSize: 13))),
            DropdownMenuItem(value: 'Personal de tierra', child: Text('Personal de tierra', style: TextStyle(fontSize: 13))),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _filaEmpleado(Map<String, String> e, bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      height: 62,
      decoration: BoxDecoration(
        color: surface,
        border: Border(bottom: BorderSide(color: border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Row(
          children: [
            SizedBox(
              width: 224,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(e['nombre']!, style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(
                    '${e['codigo']} · ${e['cargo']}',
                    style: TextStyle(color: muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            SizedBox(width: 108, child: Text(e['vuelo']!, style: TextStyle(color: text, fontSize: 13, fontWeight: FontWeight.w600))),
            SizedBox(width: 122, child: Text(e['jornada']!, style: TextStyle(color: text, fontSize: 13))),
            SizedBox(
              width: 108,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                decoration: BoxDecoration(
                  color: (e['estadoColor'] as Color).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  e['estado']!,
                  style: TextStyle(color: e['estadoColor'] as Color, fontSize: 12, fontWeight: FontWeight.w700),
                ),
              ),
            ),
            const Spacer(),
            TextButton(
              onPressed: () {},
              child: Text(
                e['estado'] == 'Disponible' ? 'Ver agenda' : 'Viendo agenda',
                style: TextStyle(color: primary, fontSize: 12, fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _diaSemana(String label, bool selected, bool isDark, Color surface, Color border, Color text, Color muted, Color primary) {
    return Container(
      width: 70,
      height: 40,
      decoration: BoxDecoration(
        color: selected ? primary.withValues(alpha: 0.1) : surface,
        border: Border.all(color: selected ? primary : border),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: Text(label, style: TextStyle(color: selected ? primary : muted, fontSize: 12, fontWeight: FontWeight.w600)),
      ),
    );
  }

  final List<Map<String, String>> _empleados = [
    {'nombre': 'Lucía Hernández', 'codigo': 'EMP-001', 'cargo': 'Copiloto', 'vuelo': 'AE 204', 'jornada': '09:30–14:30', 'estado': 'Asignada', 'estadoColor': Colors.blue.toString()},
    {'nombre': 'Diego Ramírez', 'codigo': 'EMP-002', 'cargo': 'Piloto', 'vuelo': 'AE 204', 'jornada': '09:30–14:30', 'estado': 'Asignado', 'estadoColor': Colors.blue.toString()},
    {'nombre': 'Sofía Mendoza', 'codigo': 'EMP-003', 'cargo': 'Jefa de cabina', 'vuelo': 'AE 318', 'jornada': '08:15–12:25', 'estado': 'Asignada', 'estadoColor': Colors.blue.toString()},
    {'nombre': 'Carlos Ruiz', 'codigo': 'EMP-004', 'cargo': 'TCP', 'vuelo': 'AE 318', 'jornada': '08:15–12:25', 'estado': 'Asignado', 'estadoColor': Colors.blue.toString()},
    {'nombre': 'Marina López', 'codigo': 'EMP-005', 'cargo': 'TCP', 'vuelo': 'Sin vuelo', 'jornada': '14:00–22:00', 'estado': 'Disponible', 'estadoColor': Colors.green.toString()},
    {'nombre': 'Pablo Torres', 'codigo': 'EMP-006', 'cargo': 'Piloto', 'vuelo': 'Sin vuelo', 'jornada': '14:00–22:00', 'estado': 'Disponible', 'estadoColor': Colors.green.toString()},
  ];
}
