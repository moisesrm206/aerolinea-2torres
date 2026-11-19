import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _selectedIndex = 0;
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
                          'Resumen de operaciones',
                          style: TextStyle(
                            color: text,
                            fontSize: 28,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Aerolíneas 2Torres · Centro de operaciones',
                          style: TextStyle(
                            color: muted,
                            fontSize: 14,
                          ),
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
                          style: TextStyle(
                            color: text,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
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
                      _navTab('Inicio', _selectedIndex == 0, primary, muted, () => setState(() => _selectedIndex = 0)),
                      _navTab('Vuelos', _selectedIndex == 1, primary, muted, () => setState(() => _selectedIndex = 1)),
                      _navTab('Empleados', _selectedIndex == 2, primary, muted, () => setState(() => _selectedIndex = 2)),
                      _navTab('Equipaje y check-in', _selectedIndex == 3, primary, muted, () => setState(() => _selectedIndex = 3)),
                      _navTab('Nómina', _selectedIndex == 4, primary, muted, () => setState(() => _selectedIndex = 4)),
                    ],
                  ),
                  Divider(height: 1, color: border),
                  const SizedBox(height: 8),
                  Text(
                    'Panel principal de administración',
                    style: TextStyle(color: muted, fontSize: 12),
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
                    _indicadores(isDark, surface, text, muted, border, primary),
                    const SizedBox(height: 24),
                    _graficos(isDark, surface, text, muted, border, primary),
                    const SizedBox(height: 24),
                    _tableroVuelos(isDark, surface, text, muted, border, primary),
                    const SizedBox(height: 24),
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isDark ? const Color(0xFF1F3339) : const Color(0xFFF5FAF7),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Horarios locales de cada aeropuerto. Pasajeros previstos e histórico: datos de ejemplo; se excluyen vuelos cancelados.',
                        style: TextStyle(color: muted, fontSize: 11),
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

  Widget _indicadores(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Operación de hoy', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('Base MEX · 18 nov 2026 · Actualizado a las 09:41', style: TextStyle(color: muted, fontSize: 12)),
                    ],
                  ),
                ),
                FilledButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.file_download, size: 16),
                  label: const Text('Exportar reporte'),
                  style: FilledButton.styleFrom(
                    backgroundColor: primary,
                    foregroundColor: const Color(0xFF08252D),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                _indicadorCard('Operaciones de hoy', '5', '4 salidas · 1 llegada', isDark, surface, text, muted, border, primary),
                const SizedBox(width: 16),
                _indicadorCard('En vuelo', '1', 'AE 410 · 10:47', isDark, surface, text, muted, border, primary),
                const SizedBox(width: 16),
                _indicadorCard('Próximas salidas', '2', '1 programada · 1 retrasada', isDark, surface, text, muted, border, primary),
                const SizedBox(width: 16),
                _indicadorCard('Llegadas', '1', 'AE 101 · 08:36', isDark, surface, text, muted, border, primary),
                const SizedBox(width: 16),
                _indicadorCard('Pasajeros', '512', '4 vuelos no cancelados', isDark, surface, text, muted, border, primary),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _indicadorCard(String titulo, String valor, String desc, bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Expanded(
      child: Container(
        height: 119,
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
              Text(titulo, style: TextStyle(color: muted, fontSize: 12, fontWeight: FontWeight.w600)),
              const SizedBox(height: 8),
              Text(valor, style: TextStyle(color: text, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(desc, style: TextStyle(color: muted, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _graficos(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Text('Evolución del tráfico', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w700)),
                const Spacer(),
                _periodoButton('Mayo – octubre 2026', true, isDark, surface, border, text, muted, primary),
                const SizedBox(width: 8),
                _periodoButton('Últimos 6 meses', false, isDark, surface, border, text, muted, primary),
              ],
            ),
            Divider(height: 1, color: border),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(child: _graficoBarra('Pasajeros transportados', 'Pasajeros', '83,616', isDark, surface, text, muted, border, primary)),
                const SizedBox(width: 20),
                Expanded(child: _graficoBarra('Vuelos realizados', 'Vuelos', '680', isDark, surface, text, muted, border, primary)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _periodoButton(String label, bool selected, bool isDark, Color surface, Color border, Color text, Color muted, Color primary) {
    return Container(
      height: 42,
      decoration: BoxDecoration(
        color: selected ? primary.withValues(alpha: 0.1) : surface,
        border: Border.all(color: selected ? primary : border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(label, style: TextStyle(color: selected ? primary : muted, fontSize: 12, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _graficoBarra(String titulo, String unidad, String total, bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      height: 300,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(titulo, style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text(total, style: TextStyle(color: text, fontSize: 32, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Total de mayo a octubre de 2026', style: TextStyle(color: muted, fontSize: 11)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  for (int i = 0; i < 6; i++)
                    Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Container(width: 34, height: 100 + (i * 20), decoration: BoxDecoration(color: primary.withValues(alpha: 0.3), borderRadius: BorderRadius.circular(4))),
                        const SizedBox(height: 8),
                        Text('\$0', style: TextStyle(color: muted, fontSize: 10)),
                        const SizedBox(height: 4),
                        Text('Mes', style: TextStyle(color: muted, fontSize: 10)),
                      ],
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _tableroVuelos(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              children: [
                Text('Llegadas y salidas', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w700)),
                const Spacer(),
                TextButton(
                  onPressed: () {},
                  child: Text('Ver gestión de vuelos', style: TextStyle(color: primary, fontSize: 12, fontWeight: FontWeight.w600)),
                ),
              ],
            ),
          ),
          Divider(height: 1, color: border),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Text('18 nov 2026 · Operación desde y hacia la base MEX', style: TextStyle(color: muted, fontSize: 12)),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
            child: Row(
              children: [
                _filtroChip('Todos · 5', true, isDark, surface, border, text, muted, primary),
                const SizedBox(width: 8),
                _filtroChip('Salidas · 4', false, isDark, surface, border, text, muted, primary),
                const SizedBox(width: 8),
                _filtroChip('Llegadas · 1', false, isDark, surface, border, text, muted, primary),
                const SizedBox(width: 8),
                _filtroChip('En vuelo · 1', false, isDark, surface, border, text, muted, primary),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
            child: _tablaVuelos(isDark, surface, text, muted, border, primary),
          ),
        ],
      ),
    );
  }

  Widget _filtroChip(String label, bool selected, bool isDark, Color surface, Color border, Color text, Color muted, Color primary) {
    return Container(
      height: 36,
      decoration: BoxDecoration(
        color: selected ? primary.withValues(alpha: 0.1) : surface,
        border: Border.all(color: selected ? primary : border),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Text(label, style: TextStyle(color: selected ? primary : muted, fontSize: 12, fontWeight: FontWeight.w600)),
      ),
    );
  }

  Widget _tablaVuelos(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    final vuelos = [
      {'numero': 'AE 410', 'ruta': 'MEX → MID', 'estado': 'En vuelo', 'estadoColor': primary},
      {'numero': 'AE 101', 'ruta': 'GDL → MEX', 'estado': 'Llegado', 'estadoColor': Colors.green},
      {'numero': 'AE 204', 'ruta': 'MEX → CUN', 'estado': 'Programado', 'estadoColor': primary},
      {'numero': 'AE 318', 'ruta': 'MEX → MTY', 'estado': 'Retraso +45 min', 'estadoColor': Colors.orange},
      {'numero': 'AE 126', 'ruta': 'MEX → GDL', 'estado': 'Cancelado', 'estadoColor': Colors.red},
    ];

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: surface,
        border: Border.all(color: border),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(10, 10, 10, 4),
            child: Row(
              children: [
                SizedBox(width: 64, child: Text('Vuelo', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
                SizedBox(width: 252, child: Text('Trayecto', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
                SizedBox(width: 60, child: Text('Tipo', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
                SizedBox(width: 104, child: Text('Previsto', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
                SizedBox(width: 118, child: Text('Actual', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
                SizedBox(width: 62, child: Text('Pasajeros', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
                SizedBox(width: 104, child: Text('Estado', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
                SizedBox(width: 50, child: Text('Detalle', style: TextStyle(color: muted, fontSize: 11, fontWeight: FontWeight.w600))),
              ],
            ),
          ),
          Divider(height: 1, color: border),
          ...vuelos.map((v) => _filaVuelo(v, isDark, surface, text, muted, border, primary)).toList(),
        ],
      ),
    );
  }

  Widget _filaVuelo(Map<String, dynamic> v, bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        color: surface,
        border: Border(bottom: BorderSide(color: border)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            SizedBox(width: 64, child: Text(v['numero']!, style: TextStyle(color: text, fontSize: 13, fontWeight: FontWeight.bold))),
            SizedBox(width: 252, child: Text(v['ruta']!, style: TextStyle(color: text, fontSize: 13, fontWeight: FontWeight.w600))),
            SizedBox(width: 60, child: Text('Salida', style: TextStyle(color: muted, fontSize: 11))),
            SizedBox(width: 104, child: Text('10:30–13:45', style: TextStyle(color: text, fontSize: 11))),
            SizedBox(width: 118, child: Text('Sin cambios', style: TextStyle(color: muted, fontSize: 11))),
            SizedBox(width: 62, child: Text('120', style: TextStyle(color: text, fontSize: 11, fontWeight: FontWeight.w700))),
            SizedBox(width: 104, child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: (v['estadoColor'] as Color).withValues(alpha: 0.1),
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(v['estado']!, style: TextStyle(color: v['estadoColor'] as Color, fontSize: 10, fontWeight: FontWeight.w700)),
            )),
            SizedBox(width: 50, child: TextButton(
              onPressed: () {},
              child: Text('Ver', style: TextStyle(color: primary, fontSize: 11, fontWeight: FontWeight.w600)),
            )),
          ],
        ),
      ),
    );
  }
}
