import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../services/mis_vuelos_service.dart';
import '../../services/user_service.dart';
import '../../services/vuelo_service.dart';
import '../../styles/light/light_colors.dart';
import 'home_cliente_screen.dart';
import 'mi_perfil_screen.dart';
import 'mis_vuelos_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

enum _PeriodoEstadisticas { anioActual, anioAnterior, todo }

/// Pantalla: Estadísticas personales · Tu año en el aire (Figma node 4:11683).
class EstadisticasPersonalesScreen extends StatefulWidget {
  const EstadisticasPersonalesScreen({super.key});

  @override
  State<EstadisticasPersonalesScreen> createState() =>
      _EstadisticasPersonalesScreenState();
}

class _EstadisticasPersonalesScreenState
    extends State<EstadisticasPersonalesScreen> {
  final _misVuelosService = MisVuelosService();
  final _vueloService = VueloService();
  final _userService = FirebaseService();

  late Future<_DatosEstadisticas> _futuro;
  _PeriodoEstadisticas _periodo = _PeriodoEstadisticas.anioActual;

  @override
  void initState() {
    super.initState();
    _futuro = _cargarDatos();
  }

  Future<_DatosEstadisticas> _cargarDatos() async {
    final user = FirebaseAuth.instance.currentUser;
    var nombreUsuario = user?.displayName?.trim() ?? '';

    if (user != null) {
      final perfil = await _userService.obtenerUsuarioPorId(user.uid);
      if (perfil != null && perfil.nombreCompleto.trim().isNotEmpty) {
        nombreUsuario = perfil.nombreCompleto.trim();
      }
    }
    if (nombreUsuario.isEmpty) {
      nombreUsuario = user?.email?.split('@').first ?? 'Viajero';
    }

    final todosLosViajes = await _misVuelosService.cargar();
    final realizados = todosLosViajes.where((v) => v.realizado).toList();

    final idsVuelos = realizados
        .map((v) => v.idVuelo)
        .where((id) => id.isNotEmpty)
        .toSet();
    final distanciasPorVuelo = <String, double>{};
    await Future.wait(
      idsVuelos.map((id) async {
        final vuelo = await _vueloService.obtenerVueloPorId(id);
        if (vuelo != null) {
          distanciasPorVuelo[id] = vuelo.distanciaKm;
        }
      }),
    );

    return _DatosEstadisticas(
      nombreUsuario: nombreUsuario,
      viajesRealizados: realizados,
      distanciasPorVuelo: distanciasPorVuelo,
    );
  }

  Future<void> _refrescar() async {
    setState(() {
      _futuro = _cargarDatos();
    });
    try {
      await _futuro;
    } catch (_) {}
  }

  void _onBottomNav(int index) {
    if (index == 2) return;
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
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MiPerfilScreen()),
      );
    }
  }

  String _etiquetaPeriodo() {
    final anio = DateTime.now().year;
    switch (_periodo) {
      case _PeriodoEstadisticas.anioActual:
        return '1 ene – 31 dic $anio';
      case _PeriodoEstadisticas.anioAnterior:
        return '1 ene – 31 dic ${anio - 1}';
      case _PeriodoEstadisticas.todo:
        return 'Todo el historial';
    }
  }

  List<Viaje> _filtrarPorPeriodo(List<Viaje> viajes) {
    final anio = DateTime.now().year;
    switch (_periodo) {
      case _PeriodoEstadisticas.anioActual:
        return viajes.where((v) => v.salida?.year == anio).toList();
      case _PeriodoEstadisticas.anioAnterior:
        return viajes.where((v) => v.salida?.year == anio - 1).toList();
      case _PeriodoEstadisticas.todo:
        return viajes;
    }
  }

  void _seleccionarPeriodo() {
    final anio = DateTime.now().year;
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: LightColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(
                  title: Text('Año $anio (1 ene – 31 dic $anio)'),
                  trailing: _periodo == _PeriodoEstadisticas.anioActual
                      ? const Icon(Icons.check, color: LightColors.primary)
                      : null,
                  onTap: () {
                    setState(() => _periodo = _PeriodoEstadisticas.anioActual);
                    Navigator.pop(ctx);
                  },
                ),
                ListTile(
                  title: Text('Año ${anio - 1} (1 ene – 31 dic ${anio - 1})'),
                  trailing: _periodo == _PeriodoEstadisticas.anioAnterior
                      ? const Icon(Icons.check, color: LightColors.primary)
                      : null,
                  onTap: () {
                    setState(
                      () => _periodo = _PeriodoEstadisticas.anioAnterior,
                    );
                    Navigator.pop(ctx);
                  },
                ),
                ListTile(
                  title: const Text('Todo el historial'),
                  trailing: _periodo == _PeriodoEstadisticas.todo
                      ? const Icon(Icons.check, color: LightColors.primary)
                      : null,
                  onTap: () {
                    setState(() => _periodo = _PeriodoEstadisticas.todo);
                    Navigator.pop(ctx);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: FutureBuilder<_DatosEstadisticas>(
          future: _futuro,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snapshot.hasError) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'No se pudieron cargar tus estadísticas.',
                        style: TextStyle(color: LightColors.text, fontSize: 15),
                      ),
                      const SizedBox(height: 16),
                      PrimaryActionButton(
                        label: 'Reintentar',
                        onPressed: _refrescar,
                      ),
                    ],
                  ),
                ),
              );
            }

            final datos = snapshot.data!;
            final viajes = _filtrarPorPeriodo(datos.viajesRealizados);

            final totalVuelos = viajes.length;
            final destinosUnicos = viajes
                .map((v) => v.destinoCiudad.isNotEmpty
                    ? v.destinoCiudad
                    : v.destinoCodigo)
                .where((d) => d.isNotEmpty)
                .toSet();
            final totalDestinos = destinosUnicos.length;

            final totalKm = viajes.fold<double>(
              0,
              (sum, v) => sum + (datos.distanciasPorVuelo[v.idVuelo] ?? 0),
            );
            final totalGasto = viajes.fold<double>(
              0,
              (sum, v) => sum + v.total,
            );
            final promedioGasto =
                totalVuelos > 0 ? totalGasto / totalVuelos : 0.0;

            final barrasMes = _construirBarrasMes(viajes);
            final destinosFrecuentes = _construirDestinosFrecuentes(viajes);

            return RefreshIndicator(
              onRefresh: _refrescar,
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                children: [
                  // Encabezado
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Tu año en el aire',
                              style: TextStyle(
                                color: LightColors.text,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              '${datos.nombreUsuario} · Estadísticas personales',
                              style: const TextStyle(
                                color: LightColors.muted,
                                fontSize: 12,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context)
                            ..hideCurrentSnackBar()
                            ..showSnackBar(
                              const SnackBar(
                                content: Text('Sin notificaciones nuevas.'),
                              ),
                            );
                        },
                        child: Container(
                          padding: const EdgeInsets.all(8),
                          decoration: BoxDecoration(
                            color: LightColors.surface,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: LightColors.border),
                          ),
                          child: const Icon(
                            Icons.notifications_none,
                            size: 20,
                            color: LightColors.text,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Selector de período
                  GestureDetector(
                    onTap: _seleccionarPeriodo,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 12,
                      ),
                      decoration: BoxDecoration(
                        color: LightColors.surface,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: LightColors.border),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.calendar_month_outlined,
                                size: 18,
                                color: LightColors.primary,
                              ),
                              const SizedBox(width: 8),
                              Text(
                                _etiquetaPeriodo(),
                                style: const TextStyle(
                                  color: LightColors.text,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  height: 1.28,
                                ),
                              ),
                            ],
                          ),
                          const Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                            color: LightColors.muted,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Hero card: Resumen de vuelos
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF164C3B),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFF235A46)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Vuelos realizados',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 13,
                                height: 1.28,
                              ),
                            ),
                            Icon(
                              Icons.flight_takeoff,
                              size: 22,
                              color: Colors.white,
                            ),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.baseline,
                          textBaseline: TextBaseline.alphabetic,
                          children: [
                            Text(
                              '$totalVuelos',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 44,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(
                              totalVuelos == 1
                                  ? 'nueva historia'
                                  : 'nuevas historias',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          totalDestinos == 0
                              ? 'Aún sin vuelos completados en este período.'
                              : '$totalDestinos ${totalDestinos == 1 ? 'destino' : 'destinos'}. Mucho por recordar.',
                          style: const TextStyle(
                            color: Color(0xFFC8E8D5),
                            fontSize: 12,
                            height: 1.28,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Grid 2x2: Indicadores clave
                  Row(
                    children: [
                      Expanded(
                        child: _StatMetricCard(
                          icon: Icons.alt_route,
                          value: _formatearEntero(totalKm.round()),
                          label: 'Kilómetros recorridos',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatMetricCard(
                          icon: Icons.place_outlined,
                          value: '$totalDestinos',
                          label: 'Destinos visitados',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _StatMetricCard(
                          icon: Icons.account_balance_wallet_outlined,
                          value: '\$${_formatearEntero(totalGasto.round())}',
                          label: 'Gasto total · MXN',
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _StatMetricCard(
                          icon: Icons.confirmation_number_outlined,
                          value: '\$${_formatearEntero(promedioGasto.round())}',
                          label: 'Promedio por vuelo · MXN',
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Tarjeta: Vuelos por mes (gráfico de barras)
                  BorderCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Vuelos por mes',
                              style: TextStyle(
                                color: LightColors.text,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            Text(
                              '$totalVuelos ${totalVuelos == 1 ? 'vuelo' : 'vuelos'}',
                              style: const TextStyle(
                                color: LightColors.muted,
                                fontSize: 11,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 20),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: barrasMes,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Tarjeta: Tus destinos frecuentes
                  BorderCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: const [
                            Text(
                              'Tus destinos frecuentes',
                              style: TextStyle(
                                color: LightColors.text,
                                fontSize: 17,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            Text(
                              'Vuelos',
                              style: TextStyle(
                                color: LightColors.muted,
                                fontSize: 11,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        if (destinosFrecuentes.isEmpty)
                          const Text(
                            'Tus destinos aparecerán aquí cuando completes tu primer vuelo.',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 12,
                              height: 1.28,
                            ),
                          )
                        else
                          for (var i = 0; i < destinosFrecuentes.length; i++) ...[
                            if (i > 0) const SizedBox(height: 12),
                            destinosFrecuentes[i],
                          ],
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Nota al pie
                  const Text(
                    'Solo vuelos realizados del período. Gasto con impuestos, sin reservas futuras ni canceladas. Distancias estimadas.',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 11,
                      height: 1.35,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 2,
        onSelect: _onBottomNav,
      ),
    );
  }

  List<_MonthBar> _construirBarrasMes(List<Viaje> viajes) {
    const nombresMes = [
      'Ene', 'Feb', 'Mar', 'Abr', 'May', 'Jun',
      'Jul', 'Ago', 'Sep', 'oct', 'Nov', 'Dic',
    ];
    final conteoPorMes = List<int>.filled(12, 0);
    for (final v in viajes) {
      final mes = v.salida?.month;
      if (mes != null && mes >= 1 && mes <= 12) {
        conteoPorMes[mes - 1]++;
      }
    }

    // Mostrar los 10 meses más relevantes (Ene–Oct o Mar–Dic según el mes actual)
    final inicio = DateTime.now().month > 10 ? 2 : 0;
    final indices = List<int>.generate(10, (i) => inicio + i);
    final maxCount = indices.fold<int>(
      0,
      (maxVal, idx) => conteoPorMes[idx] > maxVal ? conteoPorMes[idx] : maxVal,
    );

    return indices.map((idx) {
      final count = conteoPorMes[idx];
      final altura = (count == 0 || maxCount == 0)
          ? 3.0
          : (count / maxCount * 62).clamp(12.0, 62.0);
      final etiqueta =
          '${nombresMes[idx][0].toUpperCase()}${nombresMes[idx].substring(1)}';
      return _MonthBar(
        count: count,
        month: etiqueta,
        height: altura,
        isHighlight: maxCount > 0 && count == maxCount,
      );
    }).toList();
  }

  List<_DestinationFrequencyRow> _construirDestinosFrecuentes(
    List<Viaje> viajes,
  ) {
    final conteo = <String, int>{};
    for (final v in viajes) {
      final nombre = v.destinoCiudad.isNotEmpty
          ? v.destinoCiudad
          : v.destinoCodigo;
      if (nombre.isEmpty) continue;
      conteo[nombre] = (conteo[nombre] ?? 0) + 1;
    }
    if (conteo.isEmpty) return const [];

    final ordenados = conteo.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));
    final top = ordenados.take(6).toList();
    final maxVuelos = top.first.value;

    return top
        .map(
          (e) => _DestinationFrequencyRow(
            city: e.key,
            flights: e.value,
            percentage: maxVuelos > 0 ? e.value / maxVuelos : 0,
          ),
        )
        .toList();
  }

  String _formatearEntero(int valor) {
    return valor.toString().replaceAllMapped(
          RegExp(r'\B(?=(\d{3})+(?!\d))'),
          (_) => ',',
        );
  }
}

class _DatosEstadisticas {
  const _DatosEstadisticas({
    required this.nombreUsuario,
    required this.viajesRealizados,
    required this.distanciasPorVuelo,
  });

  final String nombreUsuario;
  final List<Viaje> viajesRealizados;
  final Map<String, double> distanciasPorVuelo;
}

class _StatMetricCard extends StatelessWidget {
  const _StatMetricCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  final IconData icon;
  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF235A46)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 19, color: LightColors.primary),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 25,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: const TextStyle(
              color: LightColors.muted,
              fontSize: 12,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthBar extends StatelessWidget {
  const _MonthBar({
    required this.count,
    required this.month,
    required this.height,
    this.isHighlight = false,
  });

  final int count;
  final String month;
  final double height;
  final bool isHighlight;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          '$count',
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 10,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          height: 62,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Container(
                width: 19,
                height: height,
                decoration: BoxDecoration(
                  color: isHighlight
                      ? const Color(0xFFC8E8D5)
                      : count == 0
                          ? const Color(0xFFD4E5D9)
                          : const Color(0xFFA4CFB5),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(4),
                    topRight: Radius.circular(4),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 6),
        Text(
          month,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 9,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}

class _DestinationFrequencyRow extends StatelessWidget {
  const _DestinationFrequencyRow({
    required this.city,
    required this.flights,
    required this.percentage,
  });

  final String city;
  final int flights;
  final double percentage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SizedBox(
          width: 105,
          child: Text(
            city,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 12,
              height: 1.28,
            ),
          ),
        ),
        Expanded(
          child: Container(
            height: 7,
            decoration: BoxDecoration(
              color: const Color(0xFFE3F2E8),
              borderRadius: BorderRadius.circular(4),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: percentage,
              child: Container(
                decoration: BoxDecoration(
                  color: const Color(0xFFC8E8D5),
                  borderRadius: BorderRadius.circular(4),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 10),
        SizedBox(
          width: 16,
          child: Text(
            '$flights',
            textAlign: TextAlign.end,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 12,
              fontWeight: FontWeight.w600,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}