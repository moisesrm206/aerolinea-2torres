import 'package:aerolinea/models/nomina.dart';
import 'package:aerolinea/styles/dark/dark_colors.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:flutter/material.dart';

class NominaEmpleadosScreen extends StatefulWidget {
  const NominaEmpleadosScreen({super.key});

  @override
  State<NominaEmpleadosScreen> createState() => _NominaEmpleadosScreenState();
}

class _NominaEmpleadosScreenState extends State<NominaEmpleadosScreen> {
  bool _isDark = false;

  final List<Nomina> _nominas = [
    Nomina(
      idNomina: 'N-001',
      idEmpleado: 'EMP-001',
      nombreEmpleado: 'Lucía Hernández',
      numeroEmpleado: 'EMP-001',
      cargo: 'Copiloto',
      percepciones: 21000,
      deducciones: 3000,
      neto: 18000,
      estado: 'lista_para_pago',
      fechaPeriodoInicio: DateTime(2026, 11, 1),
      fechaPeriodoFin: DateTime(2026, 11, 15),
      tieneIncidencia: false,
    ),
    Nomina(
      idNomina: 'N-002',
      idEmpleado: 'EMP-002',
      nombreEmpleado: 'Diego Ramírez',
      numeroEmpleado: 'EMP-002',
      cargo: 'Piloto',
      percepciones: 28000,
      deducciones: 4300,
      neto: 23700,
      estado: 'pagada',
      fechaPeriodoInicio: DateTime(2026, 11, 1),
      fechaPeriodoFin: DateTime(2026, 11, 15),
      tieneIncidencia: false,
    ),
    Nomina(
      idNomina: 'N-003',
      idEmpleado: 'EMP-003',
      nombreEmpleado: 'Sofía Mendoza',
      numeroEmpleado: 'EMP-003',
      cargo: 'Jefa de cabina',
      percepciones: 16200,
      deducciones: 2100,
      neto: 14100,
      estado: 'lista_para_pago',
      fechaPeriodoInicio: DateTime(2026, 11, 1),
      fechaPeriodoFin: DateTime(2026, 11, 15),
      tieneIncidencia: false,
    ),
    Nomina(
      idNomina: 'N-004',
      idEmpleado: 'EMP-004',
      nombreEmpleado: 'Carlos Ruiz',
      numeroEmpleado: 'EMP-004',
      cargo: 'TCP',
      percepciones: 11500,
      deducciones: 1300,
      neto: 10200,
      estado: 'en_revision',
      fechaPeriodoInicio: DateTime(2026, 11, 1),
      fechaPeriodoFin: DateTime(2026, 11, 15),
      tieneIncidencia: true,
      descripcionIncidencia: 'Jornada del 10 nov sin validar.',
    ),
    Nomina(
      idNomina: 'N-005',
      idEmpleado: 'EMP-005',
      nombreEmpleado: 'Marina López',
      numeroEmpleado: 'EMP-005',
      cargo: 'TCP',
      percepciones: 10800,
      deducciones: 1200,
      neto: 9600,
      estado: 'lista_para_pago',
      fechaPeriodoInicio: DateTime(2026, 11, 1),
      fechaPeriodoFin: DateTime(2026, 11, 15),
      tieneIncidencia: false,
    ),
    Nomina(
      idNomina: 'N-006',
      idEmpleado: 'EMP-006',
      nombreEmpleado: 'Pablo Torres',
      numeroEmpleado: 'EMP-006',
      cargo: 'Piloto',
      percepciones: 25600,
      deducciones: 3900,
      neto: 21700,
      estado: 'pagada',
      fechaPeriodoInicio: DateTime(2026, 11, 1),
      fechaPeriodoFin: DateTime(2026, 11, 15),
      tieneIncidencia: false,
    ),
  ];

  String _money(double v) {
    String s = v.toStringAsFixed(0);
    String r = '';
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) r += ',';
      r += s[i];
    }
    return '\$$r';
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
                          'Nómina de empleados',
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
                      _tab('Vuelos', primary, muted, () {}),
                      _tab('Empleados', primary, muted, () {}),
                      _tab('Equipaje y check-in', primary, muted, () {}),
                      _tab('Nómina', primary, muted, () {}),
                    ],
                  ),
                  Divider(height: 1, color: border),
                  const SizedBox(height: 8),
                  Text(
                    'Administración de personal y pagos',
                    style: TextStyle(color: muted, fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _periodo(isDark, surface, text, muted, border, primary),
            const SizedBox(height: 16),
            _resumen(isDark, surface, text, muted, border, primary),
            const SizedBox(height: 24),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(32, 0, 32, 32),
                child: _tabla(isDark, surface, text, muted, border, primary),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(String l, Color p, Color m, VoidCallback t) {
    return GestureDetector(
      onTap: t,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 16),
        child: Text(l, style: TextStyle(color: m, fontSize: 14)),
      ),
    );
  }

  Widget _periodo(bool iD, Color s, Color t, Color m, Color b, Color p) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: s, border: Border.all(color: b), borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Primera quincena · 1–15 nov 2026', style: TextStyle(color: t, fontSize: 18, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('Pago previsto: 18 nov 2026 · Frecuencia quincenal', style: TextStyle(color: m, fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(color: iD ? const Color(0xFF1F3339) : s, borderRadius: BorderRadius.circular(8)),
              child: Row(
                children: [
                  Text('Importes de ejemplo · MXN · Sin cálculo fiscal oficial', style: TextStyle(color: m, fontSize: 11)),
                  const Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: Colors.orange.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.error_outline, size: 12, color: Colors.orange),
                        const SizedBox(width: 6),
                        Text('En revisión · 1 incidencia pendiente', style: TextStyle(color: Colors.orange, fontSize: 11, fontWeight: FontWeight.w600)),
                      ],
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

  Widget _resumen(bool iD, Color s, Color t, Color m, Color b, Color p) {
    final pt = _nominas.fold<double>(0, (x, n) => x + n.percepciones);
    final dt = _nominas.fold<double>(0, (x, n) => x + n.deducciones);
    final nt = _nominas.fold<double>(0, (x, n) => x + n.neto);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(color: s, border: Border.all(color: b), borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            _card('Percepciones totales', _money(pt), '6 empleados', iD, s, t, m, b, p),
            const SizedBox(width: 16),
            _card('Deducciones totales', _money(dt), 'Retenciones y descuentos', iD, s, t, m, b, Colors.orange),
            const SizedBox(width: 16),
            _card('Neto de la nómina', _money(nt), '\$45,400 pagados · 2 empleados', iD, s, t, m, b, Colors.green),
            const SizedBox(width: 16),
            _card('Pendiente de pago', _money(nt * 0.5), '3 listas · 1 en revisión', iD, s, t, m, b, Colors.blue),
          ],
        ),
      ),
    );
  }

  Widget _card(String t, String v, String d, bool iD, Color s, Color t2, Color m, Color b, Color c) {
    return Expanded(
      child: Container(
        height: 116,
        decoration: BoxDecoration(color: s, border: Border.all(color: b), borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(t, style: TextStyle(color: m, fontSize: 14)),
              const SizedBox(height: 4),
              Text(v, style: TextStyle(color: t2, fontSize: 32, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(d, style: TextStyle(color: m, fontSize: 11)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tabla(bool iD, Color s, Color t, Color m, Color b, Color p) {
    return Container(
      decoration: BoxDecoration(color: s, border: Border.all(color: b), borderRadius: BorderRadius.circular(20)),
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
                    Expanded(child: Text('Nómina del periodo · 6 empleados', style: TextStyle(color: t, fontSize: 14, fontWeight: FontWeight.w700))),
                    Text('MXN', style: TextStyle(color: m, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 16),
                Text('Selecciona un empleado para consultar su desglose y recibo.', style: TextStyle(color: m, fontSize: 12)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(flex: 3, child: _search('Buscar nombre o n.º de empleado', iD, s, b, t, m, p)),
                    const SizedBox(width: 16),
                    SizedBox(width: 122, child: _dd('Todos los estados', iD, s, b, t, m, p, (v) => {})),
                    const SizedBox(width: 16),
                    SizedBox(width: 116, child: _dd('Todos los cargos', iD, s, b, t, m, p, (v) => {})),
                  ],
                ),
              ],
            ),
          ),
          Divider(height: 1, color: b),
          Padding(
            padding: const EdgeInsets.fromLTRB(19, 0, 19, 0),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      SizedBox(width: 250, child: Text('Empleado', style: TextStyle(color: m, fontSize: 12, fontWeight: FontWeight.w600))),
                      SizedBox(width: 104, child: Text('Percepciones', style: TextStyle(color: m, fontSize: 12, fontWeight: FontWeight.w600))),
                      SizedBox(width: 96, child: Text('Deducciones', style: TextStyle(color: m, fontSize: 12, fontWeight: FontWeight.w600))),
                      SizedBox(width: 104, child: Text('Neto', style: TextStyle(color: m, fontSize: 12, fontWeight: FontWeight.w600))),
                      SizedBox(width: 106, child: Text('Estado', style: TextStyle(color: m, fontSize: 12, fontWeight: FontWeight.w600))),
                      SizedBox(width: 96, child: Text('Acción', style: TextStyle(color: m, fontSize: 12, fontWeight: FontWeight.w600))),
                    ],
                  ),
                ),
                Divider(height: 1, color: b),
                ..._nominas.map((n) => _fila(n, iD, s, t, m, b, p)).toList(),
                Divider(height: 1, color: b),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _search(String h, bool iD, Color s, Color b, Color t, Color m, Color p) {
    return Container(
      height: 44,
      decoration: BoxDecoration(color: s, border: Border.all(color: b), borderRadius: BorderRadius.circular(12)),
      child: TextField(
        style: TextStyle(color: t, fontSize: 13),
        decoration: InputDecoration(
          hintText: h,
          hintStyle: TextStyle(color: m, fontSize: 13),
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          prefixIcon: Icon(Icons.search, size: 18, color: p),
        ),
      ),
    );
  }

  Widget _dd(String v, bool iD, Color s, Color b, Color t, Color m, Color p, ValueChanged<String?> onChanged) {
    return Container(
      height: 38,
      decoration: BoxDecoration(color: s, border: Border.all(color: b), borderRadius: BorderRadius.circular(8)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: v,
          isExpanded: true,
          style: TextStyle(color: t, fontSize: 12),
          dropdownColor: s,
          items: [
            DropdownMenuItem(value: 'Todos los estados', child: Text('Todos los estados', style: TextStyle(fontSize: 12))),
            DropdownMenuItem(value: 'Lista para pago', child: Text('Lista para pago', style: TextStyle(fontSize: 12))),
            DropdownMenuItem(value: 'Pagada', child: Text('Pagada', style: TextStyle(fontSize: 12))),
            DropdownMenuItem(value: 'En revisión', child: Text('En revisión', style: TextStyle(fontSize: 12))),
          ],
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _fila(Nomina n, bool iD, Color s, Color t, Color m, Color b, Color p) {
    Color ec;
    String el;
    switch (n.estado) {
      case 'lista_para_pago': ec = p; el = 'Lista para pago'; break;
      case 'pagada': ec = Colors.green; el = 'Pagada'; break;
      case 'en_revision': ec = Colors.orange; el = 'En revisión'; break;
      default: ec = m; el = n.estado; break;
    }
    String ac = n.estado == 'lista_para_pago' ? (n.tieneIncidencia ? 'Revisar' : 'Seleccionada') : (n.estado == 'pagada' ? 'Ver recibo' : 'Ver desglose');

    return Container(
      height: 60,
      decoration: BoxDecoration(color: s, border: Border(bottom: BorderSide(color: b))),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
        child: Row(
          children: [
            SizedBox(width: 250, child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
              Text(n.nombreEmpleado, style: TextStyle(color: t, fontSize: 13, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text('${n.numeroEmpleado} · ${n.cargo}', style: TextStyle(color: m, fontSize: 11)),
            ])),
            SizedBox(width: 104, child: Text(_money(n.percepciones), style: TextStyle(color: t, fontSize: 12, fontWeight: FontWeight.w600))),
            SizedBox(width: 96, child: Text(_money(n.deducciones), style: TextStyle(color: t, fontSize: 12, fontWeight: FontWeight.w600))),
            SizedBox(width: 104, child: Text(_money(n.neto), style: TextStyle(color: t, fontSize: 12, fontWeight: FontWeight.w600))),
            SizedBox(width: 106, child: Container(padding: EdgeInsets.symmetric(horizontal: 6, vertical: 2), decoration: BoxDecoration(color: ec.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(4)), child: Text(el, style: TextStyle(color: ec, fontSize: 11, fontWeight: FontWeight.w700)))),
            SizedBox(width: 96, child: TextButton(onPressed: () {}, child: Text(ac, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: p)))),
          ],
        ),
      ),
    );
  }
}
