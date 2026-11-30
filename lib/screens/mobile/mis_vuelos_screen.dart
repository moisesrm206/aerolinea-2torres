import 'package:aerolinea/services/mis_vuelos_service.dart';
import 'package:flutter/material.dart';


import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'check_in_loader.dart';
import 'confirmar_cancelacion_screen.dart';
import 'detalle_reserva_cancelada_screen.dart';
import 'estadisticas_personales_screen.dart';
import 'home_cliente_screen.dart';
import 'mi_perfil_screen.dart';
import 'pase_de_abordar_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

const _meses = [
  'ene', 'feb', 'mar', 'abr', 'may', 'jun',
  'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
];

String _fecha(DateTime? d) =>
    d == null ? '' : '${d.day} ${_meses[d.month - 1]} ${d.year}';

String _duracion(int m) => m <= 0 ? '' : '${m ~/ 60} h ${m % 60} min';

String _dinero(double v) {
  final entero = v.truncate().toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
  final dec = v - v.truncate();
  if (dec == 0) return '\$$entero';
  return '\$$entero.${(dec * 100).round().toString().padLeft(2, '0')}';
}

int _cmp(DateTime? a, DateTime? b) {
  if (a == null && b == null) return 0;
  if (a == null) return 1;
  if (b == null) return -1;
  return a.compareTo(b);
}

/// Pantalla principal: Mis vuelos (Figma node 4:11411).
class MisVuelosScreen extends StatefulWidget {
  const MisVuelosScreen({super.key});

  @override
  State<MisVuelosScreen> createState() => _MisVuelosScreenState();
}

class _MisVuelosScreenState extends State<MisVuelosScreen> {
  final _service = MisVuelosService();
  late Future<List<Viaje>> _futuro;
  int _tabIndex = 0; // 0: Próximos, 1: Historial

  @override
  void initState() {
    super.initState();
    _futuro = _service.cargar();
  }

  void _recargar() {
    setState(() {
      _futuro = _service.cargar();
    });
  }

  Future<void> _refrescar() async {
    _recargar();
    try {
      await _futuro;
    } catch (_) {}
  }

  /// Abre una pantalla y, al volver, recarga la lista.
  Future<void> _abrir(Widget destino) async {
    await Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => destino),
    );
    if (mounted) _recargar();
  }

  void _onBottomNav(int index) {
    if (index == 1) return;
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EstadisticasPersonalesScreen()),
      );
    } else if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MiPerfilScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: FutureBuilder<List<Viaje>>(
          future: _futuro,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError) {
              debugPrint('Error en Mis vuelos: ${snap.error}');
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'No se pudieron cargar tus vuelos.',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 16),
                      PrimaryActionButton(
                        label: 'Reintentar',
                        onPressed: _recargar,
                      ),
                    ],
                  ),
                ),
              );
            }
            return _contenido(snap.data ?? const []);
          },
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 1,
        onSelect: _onBottomNav,
      ),
    );
  }

  Widget _contenido(List<Viaje> todos) {
    final proximos = todos.where((v) => v.proximo).toList()
      ..sort((a, b) => _cmp(a.salida, b.salida));
    final realizados = todos.where((v) => v.realizado).toList()
      ..sort((a, b) => _cmp(b.salida, a.salida));
    final cancelados = todos.where((v) => v.cancelado).toList()
      ..sort((a, b) => _cmp(b.salida, a.salida));
    final historialCount = realizados.length + cancelados.length;

    return RefreshIndicator(
      onRefresh: _refrescar,
      child: ListView(
        physics: const AlwaysScrollableScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
        children: [
          _encabezado(),
          const SizedBox(height: 10),
          Container(
            decoration: const BoxDecoration(
              border: Border(bottom: BorderSide(color: LightColors.navBorder)),
            ),
            child: Row(
              children: [
                _tab('Próximos · ${proximos.length}', 0),
                const SizedBox(width: 24),
                _tab('Historial · $historialCount', 1),
              ],
            ),
          ),
          const SizedBox(height: 20),
          if (_tabIndex == 0)
            ..._vistaProximos(proximos, realizados)
          else
            ..._vistaHistorial(realizados, cancelados),
        ],
      ),
    );
  }

  Widget _encabezado() {
    return SizedBox(
      height: 66,
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Mis vuelos',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 22,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  'Cada viaje, en un solo lugar',
                  style: TextStyle(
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
                  const SnackBar(content: Text('Sin notificaciones nuevas.')),
                );
            },
            child: const FigmaAsset('bell', size: 22, color: LightColors.text),
          ),
        ],
      ),
    );
  }

  Widget _tab(String texto, int index) {
    final activo = _tabIndex == index;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => setState(() => _tabIndex = index),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            texto,
            style: TextStyle(
              color: activo ? LightColors.primary : LightColors.muted,
              fontSize: 15,
              fontWeight: activo ? FontWeight.w700 : FontWeight.w400,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 12),
          Container(
            height: 3,
            width: 100,
            color: activo ? LightColors.accent : Colors.transparent,
          ),
        ],
      ),
    );
  }

  // ---------------------------------------------------------------------
  // Pestaña "Próximos"
  // ---------------------------------------------------------------------

  List<Widget> _vistaProximos(List<Viaje> proximos, List<Viaje> realizados) {
    final recientes = realizados.take(2).toList();
    return [
      if (proximos.isEmpty)
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'No tienes viajes próximos.',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 14),
              PrimaryActionButton(
                label: 'Buscar vuelos',
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const HomeClienteScreen(),
                    ),
                  );
                },
              ),
            ],
          ),
        )
      else
        for (final v in proximos) ...[
          _tarjetaViaje(v),
          const SizedBox(height: 16),
        ],
      if (recientes.isNotEmpty) ...[
        const SizedBox(height: 8),
        Row(
          children: [
            const Expanded(
              child: Text(
                'Tus últimos viajes',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
            ),
            GestureDetector(
              onTap: () => setState(() => _tabIndex = 1),
              child: const Text(
                'Ver historial',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 14),
        BorderCard(child: Column(children: _itemsRealizados(recientes))),
      ],
    ];
  }

  Widget _tarjetaViaje(Viaje v) {
    final duracion = _duracion(v.duracionMin);
    final asiento = v.asiento.isEmpty ? '—' : v.asiento;

    return BorderCard(
      padding: EdgeInsets.zero,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Imagen de destino con estado de la reserva
            Stack(
              children: [
                _imagen(v),
                Positioned(
                  left: 16,
                  bottom: 16,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      v.confirmado
                          ? 'Reserva confirmada'
                          : (v.estado.isEmpty ? 'Reserva' : v.estado),
                      style: const TextStyle(
                        color: LightColors.primary,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${_fecha(v.salida)} · ${v.numeroVuelo}',
                          style: const TextStyle(
                            color: LightColors.text,
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            height: 1.28,
                          ),
                        ),
                      ),
                      Text(
                        v.codigo,
                        style: const TextStyle(
                          color: LightColors.primary,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Itinerario
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _Extremo(
                          hora: v.horaSalida,
                          codigo: v.origenCodigo,
                          ciudad: v.origenCiudad,
                          alineado: CrossAxisAlignment.start,
                        ),
                      ),
                      Column(
                        children: [
                          Text(
                            duracion,
                            style: const TextStyle(
                              color: LightColors.muted,
                              fontSize: 11,
                              height: 1.28,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            children: [
                              Container(
                                width: 16,
                                height: 1,
                                color: LightColors.navBorder,
                              ),
                              const SizedBox(width: 4),
                              const FigmaAsset('plane', size: 18),
                              const SizedBox(width: 4),
                              Container(
                                width: 16,
                                height: 1,
                                color: LightColors.navBorder,
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'Directo',
                            style: TextStyle(
                              color: LightColors.primary,
                              fontSize: 11,
                              height: 1.28,
                            ),
                          ),
                        ],
                      ),
                      Expanded(
                        child: _Extremo(
                          hora: v.horaLlegada,
                          codigo: v.destinoCodigo,
                          ciudad: v.destinoCiudad,
                          alineado: CrossAxisAlignment.end,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(height: 1, color: LightColors.navBorder),
                  const SizedBox(height: 16),

                  // Pasajero y acceso al check-in
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _abrir(
                      CheckInLoader(reservacionId: v.idReservacion),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            '${v.pasajero} · Asiento $asiento',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: LightColors.muted,
                              fontSize: 12,
                              height: 1.28,
                            ),
                          ),
                        ),
                        Text(
                          v.pase != null ? 'Ver pase' : 'Check-in',
                          style: const TextStyle(
                            color: LightColors.primary,
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            height: 1.28,
                          ),
                        ),
                        const SizedBox(width: 6),
                        const FigmaAsset(
                          'arrow_right',
                          size: 18,
                          color: LightColors.muted,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  PrimaryActionButton(
                    label: v.pase != null
                        ? 'Ver pase de abordar'
                        : 'Hacer check-in',
                    icon: 'scan_line',
                    onPressed: () => _abrir(
                      v.pase != null
                          ? PaseDeAbordarScreen(
                              passenger: v.pasajero,
                              flightNumber: v.numeroVuelo,
                              date: _fecha(v.salida),
                              bookingCode: v.codigo,
                              originCode: v.origenCodigo,
                              originCity: v.origenCiudad,
                              destinationCode: v.destinoCodigo,
                              destinationCity: v.destinoCiudad,
                              departureTime: v.horaSalida,
                              arrivalTime: v.horaLlegada,
                              duration: duracion,
                              terminal: v.terminal,
                              gate: v.puerta,
                              seat: v.asiento,
                              group: v.grupo,
                              boardingTime: v.horaAbordaje,
                              gateCloseTime: v.cierrePuerta,
                              codigoQr: v.pase!.codigoQr,
                            )
                          : CheckInLoader(reservacionId: v.idReservacion),
                    ),
                  ),
                  if (!v.cancelado) ...[
                    const SizedBox(height: 8),
                    GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () => _abrir(
                        ConfirmarCancelacionScreen(
                          reservacionId: v.idReservacion,
                        ),
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        child: Text(
                          'Cancelar reserva',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: LightColors.muted,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            height: 1.28,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagen(Viaje v) {
    final respaldo = Container(
      height: 117,
      width: double.infinity,
      color: LightColors.accent,
    );
    if (v.destinoCodigo.toUpperCase() != 'CUN') return respaldo;
    return Image.asset(
      'lib/assets/figma/cancun.png',
      height: 117,
      width: double.infinity,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => respaldo,
    );
  }

  // ---------------------------------------------------------------------
  // Pestaña "Historial"
  // ---------------------------------------------------------------------

  List<Widget> _vistaHistorial(List<Viaje> realizados, List<Viaje> cancelados) {
    if (realizados.isEmpty && cancelados.isEmpty) {
      return const [
        Text(
          'Aún no tienes viajes en tu historial.',
          style: TextStyle(
            color: LightColors.muted,
            fontSize: 13,
            height: 1.28,
          ),
        ),
      ];
    }
    return [
      if (realizados.isNotEmpty) ...[
        const Text(
          'Viajes realizados',
          style: TextStyle(
            color: LightColors.text,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 14),
        BorderCard(child: Column(children: _itemsRealizados(realizados))),
        const SizedBox(height: 20),
      ],
      if (cancelados.isNotEmpty) ...[
        const Text(
          'Reservas canceladas',
          style: TextStyle(
            color: LightColors.text,
            fontSize: 18,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 14),
        for (final v in cancelados) ...[
          _CanceladaTile(
            titulo:
                '${v.destinoCiudad.isNotEmpty ? v.destinoCiudad : v.destinoCodigo} · ${_fecha(v.salida)}',
            subtitulo: '${v.codigo} · Cancelada · Ver detalle',
            onTap: () => _abrir(
              DetalleReservaCanceladaScreen(reservacionId: v.idReservacion),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    ];
  }

  List<Widget> _itemsRealizados(List<Viaje> lista) {
    final out = <Widget>[];
    for (var i = 0; i < lista.length; i++) {
      if (i > 0) {
        out.add(const Divider(height: 24, color: LightColors.navBorder));
      }
      final v = lista[i];
      out.add(
        _PastFlightItem(
          city: v.destinoCiudad.isNotEmpty ? v.destinoCiudad : v.destinoCodigo,
          routeInfo:
              '${_fecha(v.salida)} · ${v.origenCodigo} → ${v.destinoCodigo}',
          price: v.total > 0 ? _dinero(v.total) : '',
        ),
      );
    }
    return out;
  }
}

class _Extremo extends StatelessWidget {
  const _Extremo({
    required this.hora,
    required this.codigo,
    required this.ciudad,
    required this.alineado,
  });

  final String hora;
  final String codigo;
  final String ciudad;
  final CrossAxisAlignment alineado;

  @override
  Widget build(BuildContext context) {
    final fin = alineado == CrossAxisAlignment.end;
    return Column(
      crossAxisAlignment: alineado,
      children: [
        Text(
          hora,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 23,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
        Text(
          codigo,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
        Text(
          ciudad,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: fin ? TextAlign.end : TextAlign.start,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 11,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}

class _CanceladaTile extends StatelessWidget {
  const _CanceladaTile({
    required this.titulo,
    required this.subtitulo,
    required this.onTap,
  });

  final String titulo;
  final String subtitulo;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: LightColors.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: LightColors.borderStrong),
        ),
        child: Row(
          children: [
            const FigmaAsset('x', size: 20, color: LightColors.dangerText),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    titulo,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitulo,
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 11,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
            ),
            const FigmaAsset(
              'arrow_right',
              size: 18,
              color: LightColors.muted,
            ),
          ],
        ),
      ),
    );
  }
}

class _PastFlightItem extends StatelessWidget {
  const _PastFlightItem({
    required this.city,
    required this.routeInfo,
    required this.price,
  });

  final String city;
  final String routeInfo;
  final String price;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: LightColors.navIndicator,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: LightColors.borderStrong),
          ),
          child: const FigmaAsset('plane_landing', size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                city,
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                routeInfo,
                style: const TextStyle(
                  color: LightColors.muted,
                  fontSize: 11,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (price.isNotEmpty)
              Text(
                price,
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
            const SizedBox(height: 4),
            const Text(
              'Realizado',
              style: TextStyle(
                color: LightColors.primary,
                fontSize: 10,
                height: 1.28,
              ),
            ),
          ],
        ),
      ],
    );
  }
}