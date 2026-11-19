import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

class GestionVuelosScreen extends StatefulWidget {
  const GestionVuelosScreen({super.key});

  @override
  State<GestionVuelosScreen> createState() => _GestionVuelosScreenState();
}

class _GestionVuelosScreenState extends State<GestionVuelosScreen> {
  String _selectedFilter = 'Todos los estados';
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
                          'Gestión de vuelos',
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
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.notifications_outlined, size: 22),
                    style: IconButton.styleFrom(
                      backgroundColor: surface,
                      side: BorderSide(color: border),
                      shape: const CircleBorder(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  FilledButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, size: 18),
                    label: const Text('Crear horario de vuelo'),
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
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(width: 320, child: _resumenOperativo(isDark, surface, text, muted, border, primary)),
                    const SizedBox(width: 20),
                    Expanded(child: _listadoVuelos(isDark, surface, text, muted, border, primary)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _resumenOperativo(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    return DecoratedBox(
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
            Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: surface,
                border: Border.all(color: border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, size: 18, color: primary),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text('Hoy, 18 nov 2026', style: TextStyle(color: text, fontSize: 14, fontWeight: FontWeight.w600)),
                  ),
                  Icon(Icons.keyboard_arrow_down, size: 18, color: primary),
                ],
              ),
            ),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Container(width: 6, height: 6, decoration: BoxDecoration(color: primary, shape: BoxShape.circle)),
                    SizedBox(width: 6),
                    Text('En tiempo real', style: TextStyle(color: primary, fontSize: 12, fontWeight: FontWeight.w600)),
                  ],
                ),
                Text('Actualizado 09:41', style: TextStyle(color: muted, fontSize: 11)),
              ],
            ),
            SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 12),
              decoration: BoxDecoration(
                color: surface,
                border: Border.all(color: border),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  for (final s in _statuses)
                    Expanded(child: Column(
                      children: [
                        Text(s['count']!, style: TextStyle(color: s['color'] as Color, fontSize: 20, fontWeight: FontWeight.w700)),
                        SizedBox(height: 4),
                        Text(s['label']!, textAlign: TextAlign.center, style: TextStyle(color: s['color'] as Color, fontSize: 10)),
                      ],
                    )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  final List<Map<String, dynamic>> _statuses = [
    {'label': 'Programados', 'count': '1', 'color': Colors.blue},
    {'label': 'Retrasados', 'count': '1', 'color': Colors.orange},
    {'label': 'Cancelados', 'count': '1', 'color': Colors.red},
    {'label': 'Salidos', 'count': '1', 'color': Colors.lightBlue},
    {'label': 'Llegados', 'count': '1', 'color': Colors.purple},
  ];

  Widget _listadoVuelos(bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    final vuelos = [
      {'numero': 'AE 204', 'status': 'Programado', 'statusColor': primary, 'route': 'MEX → CUN', 'times': '10:30 → 13:45', 'cities': 'Ciudad de México · Cancún', 'note': 'Salida y llegada previstas · Puerta 12'},
      {'numero': 'AE 318', 'status': 'Retrasado', 'statusColor': Colors.orange, 'route': 'MEX → MTY', 'times': '10:00 → 11:40', 'cities': 'Ciudad de México · Monterrey', 'note': 'Antes 09:15 → 10:55 · +45 min · Revisión técnica'},
      {'numero': 'AE 126', 'status': 'Cancelado', 'statusColor': Colors.red, 'route': 'MEX → GDL', 'times': '11:15 → 12:35', 'cities': 'Ciudad de México · Guadalajara', 'note': 'Horario cancelado · Meteorología en destino'},
      {'numero': 'AE 410', 'status': 'Salido', 'statusColor': Colors.lightBlue, 'route': 'MEX → MID', 'times': '08:50 → 10:45', 'cities': 'Ciudad de México · Mérida', 'note': 'Salida real 08:52 · Llegada estimada 10:47'},
      {'numero': 'AE 101', 'status': 'Llegado', 'statusColor': Colors.purple, 'route': 'GDL → MEX', 'times': '07:20 → 08:40', 'cities': 'Guadalajara · Ciudad de México', 'note': 'Llegada real 08:36 · En posición 24'},
    ];

    final filtered = _selectedFilter == 'Todos los estados'
        ? vuelos
        : vuelos.where((v) => v['status'] == _selectedFilter).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(child: Text('Vuelos de hoy · 5', style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w700))),
            PopupMenuButton<String>(
              initialValue: _selectedFilter,
              onSelected: (v) => setState(() => _selectedFilter = v!),
              color: surface,
              itemBuilder: (_) => [
                PopupMenuItem(value: 'Todos los estados', child: Text('Todos los estados')),
                PopupMenuItem(value: 'Programado', child: Text('Programado')),
                PopupMenuItem(value: 'Retrasado', child: Text('Retrasado')),
                PopupMenuItem(value: 'Cancelado', child: Text('Cancelado')),
              ],
              child: Row(
                children: [
                  Text(_selectedFilter, style: TextStyle(color: primary, fontSize: 12, fontWeight: FontWeight.w600)),
                  Icon(Icons.keyboard_arrow_down, color: primary, size: 16),
                ],
              ),
            ),
          ],
        ),
        SizedBox(height: 16),
        Text('Salida → llegada · Horas locales de cada aeropuerto', style: TextStyle(color: muted, fontSize: 11)),
        SizedBox(height: 16),
        Wrap(
          spacing: 16,
          runSpacing: 16,
          children: filtered.map((v) => _vueloCard(v, isDark, surface, text, muted, border, primary)).toList(),
        ),
      ],
    );
  }

  Widget _vueloCard(Map<String, dynamic> v, bool isDark, Color surface, Color text, Color muted, Color border, Color primary) {
    final statusColor = v['statusColor'] as Color;
    return SizedBox(
      width: 320,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: surface,
          border: Border.all(color: border),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(child: Text(v['numero'] as String, style: TextStyle(color: text, fontSize: 13, fontWeight: FontWeight.w700))),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                    decoration: BoxDecoration(color: statusColor.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(6)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(_statusIcon(v['status'] as String), size: 12, color: statusColor),
                        SizedBox(width: 5),
                        Text(v['status'] as String, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Row(
                children: [
                  Text(v['route'] as String, style: TextStyle(color: text, fontSize: 18, fontWeight: FontWeight.w700)),
                  const Spacer(),
                  Text(v['times'] as String, style: TextStyle(color: text, fontSize: 16, fontWeight: FontWeight.w700)),
                ],
              ),
              SizedBox(height: 4),
              Text(v['cities'] as String, style: TextStyle(color: muted, fontSize: 11)),
              SizedBox(height: 4),
              Text(v['note'] as String, style: TextStyle(color: muted, fontSize: 11, height: 1.28)),
              SizedBox(height: 12),
              Divider(height: 1, color: const Color(0xFF34465E)),
              SizedBox(height: 8),
              _resourceRow(Icons.flight, 'Aeronave pendiente', const Color(0xFFF6C66F), 'Asignar', isDark, surface, text, muted, border, primary, () {}),
              _resourceRow(Icons.people_outline, 'Equipo pendiente', muted, 'Asignar', isDark, surface, text, muted, border, primary, () {}),
              SizedBox(height: 8),
              Row(
                children: [
                  Expanded(child: _actionBtn(Icons.edit_outlined, 'Modificar horario', primary, () {})),
                  SizedBox(width: 8),
                  Expanded(child: _actionBtn(Icons.delete_outline, 'Eliminar horario', Colors.red, () {})),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  IconData _statusIcon(String s) {
    switch (s) {
      case 'schedule': return Icons.schedule;
      case 'cancel': return Icons.cancel_outlined;
      case 'flight_takeoff': return Icons.flight_takeoff;
      case 'flight_land': return Icons.flight_land;
      default: return Icons.calendar_today;
    }
  }

  Widget _resourceRow(IconData icon, String label, Color color, String action, bool isDark, Color surface, Color text, Color muted, Color border, Color primary, VoidCallback onPressed) {
    return SizedBox(
      height: 36,
      child: Row(
        children: [
          Icon(icon, size: 16, color: color),
          SizedBox(width: 8),
          Expanded(child: Text(label, style: TextStyle(color: color, fontSize: 12))),
          if (action.isNotEmpty)
            TextButton(
              onPressed: onPressed,
              style: TextButton.styleFrom(
                backgroundColor: const Color(0xFF1B3047),
                foregroundColor: primary,
                minimumSize: Size.zero,
                padding: EdgeInsets.symmetric(horizontal: 10),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: Text(action, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
            ),
        ],
      ),
    );
  }

  Widget _actionBtn(IconData icon, String label, Color color, VoidCallback onPressed) {
    return OutlinedButton.icon(
      onPressed: onPressed,
      icon: Icon(icon, size: 16),
      label: Text(label, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
      style: OutlinedButton.styleFrom(
        foregroundColor: color,
        side: BorderSide(color: const Color(0xFF34465E)),
        minimumSize: Size(0, 40),
        padding: EdgeInsets.symmetric(horizontal: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }
}
