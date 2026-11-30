import 'package:aerolinea/controllers/home_cliente_controller.dart';
import 'package:aerolinea/models/vuelo.dart';
import 'package:aerolinea/screens/mobile/estadisticas_personales_screen.dart';
import 'package:aerolinea/screens/mobile/flight_detail_screen.dart';
import 'package:aerolinea/screens/mobile/mi_perfil_screen.dart';
import 'package:aerolinea/screens/mobile/mis_vuelos_screen.dart';
import 'package:aerolinea/screens/mobile/widgets/app_bottom_navigation.dart';
import 'package:aerolinea/styles/light/light_colors.dart';
import 'package:aerolinea/widgets/figma_asset.dart';

import 'widgets/vuelo_card.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Pantalla principal del cliente.
///
/// Implementa el frame "Inicio y búsqueda · Tema claro" de Figma: saludo,
/// buscador de vuelos, destino destacado, beneficio de servicio y navegación
/// principal.
class HomeClienteScreen extends StatelessWidget {
  const HomeClienteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const _HomeClienteView();
  }
}

class _HomeClienteView extends StatefulWidget {
  const _HomeClienteView();

  @override
  State<_HomeClienteView> createState() => _HomeClienteViewState();
}

class _HomeClienteViewState extends State<_HomeClienteView> {
  String _origen = '';
  String _destino = '';

  List<Vuelo> _vuelosResultados = [];
  bool _buscando = false;

  bool _soloIda = true;
  DateTime _fechaSalida = DateTime.now();
  int _adultos = 1;
  int _ninos = 0;
  int _bebes = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _cargarRutas());
  }

  List<String> get _aeropuertos {
    final controller = context.read<HomeClienteController>();
    final opciones = <String>{};
    for (final vuelo in controller.vuelos) {
      for (final ubicacion in [vuelo.origen, vuelo.destino]) {
        final ciudad = ubicacion['ciudad']?.toString().trim() ?? '';
        final codigo = ubicacion['codigo']?.toString().trim() ?? '';
        final nombre = [
          if (ciudad.isNotEmpty) ciudad,
          if (codigo.isNotEmpty) codigo,
        ].join(' · ');
        if (nombre.isNotEmpty) opciones.add(nombre);
      }
    }
    return opciones.toList()..sort();
  }

  String _nombreUbicacion(Map<String, dynamic> ubicacion) {
    final ciudad = ubicacion['ciudad']?.toString().trim() ?? '';
    final codigo = ubicacion['codigo']?.toString().trim() ?? '';
    return [
      if (ciudad.isNotEmpty) ciudad,
      if (codigo.isNotEmpty) codigo,
    ].join(' · ');
  }

  Future<void> _cargarRutas() async {
    final controller = context.read<HomeClienteController>();
    await controller.obtenerVuelos();
    if (!mounted) return;

    final vuelosDisponibles = controller.vuelos.where(
      (vuelo) =>
          vuelo.origen.isNotEmpty &&
          vuelo.destino.isNotEmpty &&
          vuelo.estado.toLowerCase() != 'cancelado',
    );
    if (vuelosDisponibles.isNotEmpty) {
      final vuelo = vuelosDisponibles.first;
      setState(() {
        _origen = _nombreUbicacion(vuelo.origen);
        _destino = _nombreUbicacion(vuelo.destino);
      });
    } else if (controller.error != null) {
      _mostrarSnack(controller.error!);
    }
  }

  String get _resumenPasajeros {
    final partes = <String>[];
    if (_adultos > 0) {
      partes.add('$_adultos ${_adultos == 1 ? 'adulto' : 'adultos'}');
    }
    if (_ninos > 0) {
      partes.add('$_ninos ${_ninos == 1 ? 'niño' : 'niños'}');
    }
    if (_bebes > 0) {
      partes.add('$_bebes ${_bebes == 1 ? 'bebé' : 'bebés'}');
    }
    return partes.isEmpty ? '1 adulto' : partes.join(' · ');
  }

  String _formatearFecha(DateTime fecha) {
    const meses = [
      'ene',
      'feb',
      'mar',
      'abr',
      'may',
      'jun',
      'jul',
      'ago',
      'sep',
      'oct',
      'nov',
      'dic',
    ];
    return '${fecha.day} ${meses[fecha.month - 1]} ${fecha.year}';
  }

  void _mostrarSnack(String mensaje) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(mensaje)));
  }

  Future<String?> _elegirOrigen() async {
    if (_aeropuertos.isEmpty) {
      _mostrarSnack('No hay rutas disponibles para seleccionar.');
      return null;
    }
    return showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => ListView(
        shrinkWrap: true,
        children: _aeropuertos
            .map(
              (o) => ListTile(
                title: Text(o),
                onTap: () => Navigator.pop(sheetContext, o),
              ),
            )
            .toList(),
      ),
    );
  }

  Future<String?> _elegirDestino() async {
    final opciones = _aeropuertos.where((opcion) => opcion != _origen).toList();
    if (opciones.isEmpty) {
      _mostrarSnack('No hay destinos disponibles para esta ruta.');
      return null;
    }
    return showModalBottomSheet<String>(
      context: context,
      builder: (sheetContext) => ListView(
        shrinkWrap: true,
        children: opciones
            .map(
              (o) => ListTile(
                title: Text(o),
                onTap: () => Navigator.pop(sheetContext, o),
              ),
            )
            .toList(),
      ),
    );
  }

DateTime _soloFecha(DateTime d) => DateTime(d.year, d.month, d.day);

Future<void> _buscarVuelos() async {
  if (_origen.isEmpty || _destino.isEmpty) {
    _mostrarSnack('Selecciona un origen y un destino.');
    return;
  }
  setState(() => _buscando = true);
  final controller = context.read<HomeClienteController>();
  await controller.obtenerVuelos();
  if (!mounted) return;
  if (controller.error != null) {
    setState(() => _buscando = false);
    _mostrarSnack(controller.error!);
    return;
  }

  final codOrigen = _origen.split(' · ').last.trim().toUpperCase();
  final codDestino = _destino.split(' · ').last.trim().toUpperCase();
  final desde = _soloFecha(_fechaSalida);

  final porRuta = controller.vuelos
      .where((v) =>
          (v.origen['codigo']?.toString() ?? '').trim().toUpperCase() ==
              codOrigen &&
          (v.destino['codigo']?.toString() ?? '').trim().toUpperCase() ==
              codDestino)
      .toList();
  final porFecha = porRuta.where((v) => !v.fechaSalida.isBefore(desde)).toList();
  final resultados = porFecha
      .where((v) => v.estado.toLowerCase() != 'cancelado')
      .toList()
    ..sort((a, b) => a.fechaSalida.compareTo(b.fechaSalida));

  debugPrint('Total: ${controller.vuelos.length} | '
      'ruta $codOrigen→$codDestino: ${porRuta.length} | '
      'desde $desde: ${porFecha.length} | '
      'no cancelados: ${resultados.length}');
  for (final v in porRuta) {
    debugPrint('  ${v.numeroVuelo} salida=${v.fechaSalida} estado=${v.estado}');
  }

  setState(() {
    _vuelosResultados = resultados;
    _buscando = false;
  });
  if (resultados.isEmpty) {
    _mostrarSnack('No hay vuelos disponibles para los criterios elegidos.');
  }
}
  Future<void> _seleccionarFecha() async {
    final fecha = await showDatePicker(
      context: context,
      initialDate: _fechaSalida.isBefore(DateTime.now())
          ? DateTime.now()
          : _fechaSalida,
      firstDate: DateTime.now(),
      lastDate: DateTime(2027, 12, 31),
      helpText: 'Selecciona la fecha de salida',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );
    if (!mounted || fecha == null) return;
    setState(() => _fechaSalida = fecha);
  }

  Future<void> _seleccionarPasajeros() async {
    var adultos = _adultos;
    var ninos = _ninos;
    var bebes = _bebes;

    final guardar = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      backgroundColor: LightColors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (sheetContext) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            return SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Row(
                      children: [
                        const Expanded(
                          child: Text(
                            'Pasajeros',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 19,
                              fontWeight: FontWeight.w700,
                              height: 1.28,
                            ),
                          ),
                        ),
                        IconButton(
                          onPressed: () => Navigator.pop(sheetContext),
                          icon: const Icon(
                            Icons.close,
                            color: LightColors.muted,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    _PassengerCounter(
                      titulo: 'Adultos',
                      subtitulo: '12 años o más',
                      valor: adultos,
                      min: 1,
                      onChanged: (valor) =>
                          setSheetState(() => adultos = valor),
                    ),
                    const Divider(height: 24, color: LightColors.navBorder),
                    _PassengerCounter(
                      titulo: 'Niños',
                      subtitulo: 'De 2 a 11 años',
                      valor: ninos,
                      onChanged: (valor) => setSheetState(() => ninos = valor),
                    ),
                    const Divider(height: 24, color: LightColors.navBorder),
                    _PassengerCounter(
                      titulo: 'Bebés',
                      subtitulo: 'Menores de 2 años',
                      valor: bebes,
                      onChanged: (valor) => setSheetState(() => bebes = valor),
                    ),
                    const SizedBox(height: 24),
                    SizedBox(
                      height: 54,
                      child: FilledButton(
                        onPressed: () => Navigator.pop(sheetContext, true),
                        style: FilledButton.styleFrom(
                          backgroundColor: LightColors.accent,
                          foregroundColor: LightColors.text,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          textStyle: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        child: const Text('Listo'),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );

    if (!mounted || guardar != true) return;
    setState(() {
      _adultos = adultos;
      _ninos = ninos;
      _bebes = bebes;
    });
  }

  @override
  Widget build(BuildContext context) {
    final nombre = context.watch<HomeClienteController>().usuarioNombre ?? '';

    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _WelcomeHeader(
                nombre: nombre,
                onNotificaciones: () =>
                    _mostrarSnack('No tienes notificaciones nuevas.'),
              ),
              const SizedBox(height: 20),
              _FlightSearchCard(
                soloIda: _soloIda,
                onTipoViajeChanged: (soloIda) =>
                    setState(() => _soloIda = soloIda),
                origen: _origen.isEmpty ? 'Selecciona origen' : _origen,
                destino: _destino.isEmpty ? 'Selecciona destino' : _destino,
                fechaSalida: _formatearFecha(_fechaSalida),
                pasajeros: _resumenPasajeros,
                onFechaTap: _seleccionarFecha,
                onPasajerosTap: _seleccionarPasajeros,
                onBuscar: _buscarVuelos,
                onOrigenTap: () async {
                  final origen = await _elegirOrigen();
                  if (origen != null) setState(() => _origen = origen);
                },
                onDestinoTap: () async {
                  final destino = await _elegirDestino();
                  if (destino != null) setState(() => _destino = destino);
                },
              ),
              if (_buscando) ...[
                const SizedBox(height: 20),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: CircularProgressIndicator()),
                ),
              ] else if (_vuelosResultados.isNotEmpty) ...[
                const SizedBox(height: 20),
                for (final v in _vuelosResultados)
                  VueloCard(
                    numeroVuelo: v.numeroVuelo,
                    origen: v.origen['codigo']?.toString() ?? '',
                    destino: v.destino['codigo']?.toString() ?? '',
                    fecha: _formatearFecha(v.fechaSalida),
                    hora: v.horaEmbarque,
                    estado: v.estado,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => FlightDetailScreen(
                          vuelo: v,
                          adultos: _adultos,
                          ninos: _ninos,
                          bebes: _bebes,
                        ),
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 20),
              _InspirationHeader(
                onVerDestinos: () =>
                    _mostrarSnack('Próximamente: más destinos para ti.'),
              ),
              const SizedBox(height: 20),
              const _DestinationCard(),
              const SizedBox(height: 20),
              const _ServiceBenefit(),
            ],
          ),
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 0,
        onSelect: (index) {
          if (index == 0) return;
          if (index == 1) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
            );
          } else if (index == 2) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const EstadisticasPersonalesScreen(),
              ),
            );
          } else if (index == 3) {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const MiPerfilScreen()),
            );
          }
        },
      ),
    );
  }
}

class _WelcomeHeader extends StatelessWidget {
  const _WelcomeHeader({required this.nombre, required this.onNotificaciones});

  final String nombre;
  final VoidCallback onNotificaciones;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 66,
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Hola, $nombre',
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 13,
                    fontWeight: FontWeight.w400,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 3),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    '¿A dónde volamos?',
                    maxLines: 1,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 28,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Material(
            color: LightColors.surface,
            shape: const CircleBorder(
              side: BorderSide(color: LightColors.borderStrong),
            ),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: onNotificaciones,
              child: const SizedBox(
                width: 42,
                height: 42,
                child: Center(child: FigmaAsset('bell', size: 22)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _FlightSearchCard extends StatelessWidget {
  const _FlightSearchCard({
    required this.soloIda,
    required this.onTipoViajeChanged,
    required this.origen,
    required this.destino,
    required this.fechaSalida,
    required this.pasajeros,
    required this.onFechaTap,
    required this.onPasajerosTap,
    required this.onBuscar,
    this.onOrigenTap,
    this.onDestinoTap,
  });

  final bool soloIda;
  final ValueChanged<bool> onTipoViajeChanged;
  final String origen;
  final String destino;
  final String fechaSalida;
  final String pasajeros;
  final VoidCallback onFechaTap;
  final VoidCallback onPasajerosTap;
  final VoidCallback onBuscar;
  final VoidCallback? onOrigenTap;
  final VoidCallback? onDestinoTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LightColors.borderStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _TripTypeSelector(soloIda: soloIda, onChanged: onTipoViajeChanged),
          const SizedBox(height: 16),
          _SearchField(
            label: 'Origen',
            icon: 'plane_takeoff',
            value: origen,
            labelWeight: FontWeight.w500,
            onTap: onOrigenTap,
          ),
          const SizedBox(height: 12),
          _SearchField(
            label: 'Destino',
            icon: 'plane_landing',
            value: destino,
            labelWeight: FontWeight.w500,
            onTap: onDestinoTap,
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _MetaField(
                  label: 'Salida',
                  icon: 'calendar_days',
                  value: fechaSalida,
                  onTap: onFechaTap,
                ),
              ),
              const SizedBox(width: 12),
              SizedBox(
                width: 112,
                child: _MetaField(
                  label: 'Pasajeros',
                  icon: 'user_round',
                  value: pasajeros,
                  onTap: onPasajerosTap,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _SearchButton(onPressed: onBuscar),
        ],
      ),
    );
  }
}

class _TripTypeSelector extends StatelessWidget {
  const _TripTypeSelector({required this.soloIda, required this.onChanged});

  final bool soloIda;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: LightColors.surfaceAlt,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: LightColors.borderStrong),
      ),
      child: Row(
        children: [
          Expanded(
            child: _TripTypeOption(
              label: 'Solo ida',
              selected: soloIda,
              onTap: () => onChanged(true),
            ),
          ),
          Expanded(
            child: _TripTypeOption(
              label: 'Ida y vuelta',
              selected: !soloIda,
              onTap: () => onChanged(false),
            ),
          ),
        ],
      ),
    );
  }
}

class _TripTypeOption extends StatelessWidget {
  const _TripTypeOption({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      selected: selected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: 36,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? LightColors.accent : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: selected ? LightColors.borderStrong : Colors.transparent,
            ),
          ),
          child: Text(
            label,
            maxLines: 1,
            style: TextStyle(
              color: selected ? LightColors.text : LightColors.muted,
              fontSize: 13,
              fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
              height: 1.28,
            ),
          ),
        ),
      ),
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.label,
    required this.icon,
    required this.value,
    this.labelWeight = FontWeight.w400,
    this.onTap,
  });

  final String label;
  final String icon;
  final String value;
  final FontWeight labelWeight;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text(
          label,
          style: TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            fontWeight: labelWeight,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 6),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onTap,
          child: Container(
            constraints: const BoxConstraints(minHeight: 54),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              color: LightColors.surface,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              children: [
                FigmaAsset(icon, size: 19),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 15,
                      fontWeight: FontWeight.w400,
                      height: 1.28,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _MetaField extends StatelessWidget {
  const _MetaField({
    required this.label,
    required this.icon,
    required this.value,
    required this.onTap,
  });

  final String label;
  final String icon;
  final String value;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              color: LightColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 5),
          SizedBox(
            height: 44,
            child: Row(
              children: [
                FigmaAsset(icon, size: 20),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    value,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SearchButton extends StatelessWidget {
  const _SearchButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: LightColors.accent,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: const SizedBox(
          height: 54,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              FigmaAsset('search', size: 19),
              SizedBox(width: 10),
              Text(
                'Buscar vuelos',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InspirationHeader extends StatelessWidget {
  const _InspirationHeader({required this.onVerDestinos});

  final VoidCallback onVerDestinos;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'Un cambio de aire',
            style: TextStyle(
              color: LightColors.text,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
        ),
        GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onVerDestinos,
          child: const Text(
            'Ver destinos',
            style: TextStyle(
              color: LightColors.primary,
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

class _DestinationCard extends StatelessWidget {
  const _DestinationCard();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 178,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('lib/assets/figma/mar_caribe.png', fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Color(0xDB163E30), Color(0x00163E30)],
                ),
              ),
            ),
            const Positioned(
              left: 20,
              right: 20,
              bottom: 20,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'EL CARIBE TE LLAMA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Cancún, a tu ritmo',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 25,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                    ),
                  ),
                  SizedBox(height: 5),
                  Text(
                    'Playas infinitas. Nuevas historias.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      height: 1.28,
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
}

class _ServiceBenefit extends StatelessWidget {
  const _ServiceBenefit();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        const FigmaAsset('headset', size: 20),
        const SizedBox(width: 10),
        const Expanded(
          child: Text(
            'Estamos contigo antes, durante y después.',
            style: TextStyle(
              color: LightColors.muted,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}

class _PassengerCounter extends StatelessWidget {
  const _PassengerCounter({
    required this.titulo,
    required this.subtitulo,
    required this.valor,
    required this.onChanged,
    this.min = 0,
  });

  final String titulo;
  final String subtitulo;
  final int valor;
  final ValueChanged<int> onChanged;
  final int min;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                titulo,
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitulo,
                style: const TextStyle(color: LightColors.muted, fontSize: 12),
              ),
            ],
          ),
        ),
        _CounterButton(
          icon: Icons.remove,
          enabled: valor > min,
          onTap: () => onChanged(valor - 1),
        ),
        SizedBox(
          width: 36,
          child: Text(
            '$valor',
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        _CounterButton(
          icon: Icons.add,
          enabled: valor < 9,
          onTap: () => onChanged(valor + 1),
        ),
      ],
    );
  }
}

class _CounterButton extends StatelessWidget {
  const _CounterButton({
    required this.icon,
    required this.enabled,
    required this.onTap,
  });

  final IconData icon;
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 34,
      height: 34,
      child: Material(
        color: Colors.transparent,
        shape: CircleBorder(
          side: BorderSide(
            color: enabled ? LightColors.borderStrong : LightColors.border,
          ),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: enabled ? onTap : null,
          child: Icon(
            icon,
            size: 18,
            color: enabled ? LightColors.text : LightColors.muted,
          ),
        ),
      ),
    );
  }
}
