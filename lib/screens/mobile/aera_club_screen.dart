import 'package:aerolinea/models/BiTorresMovimiento.dart';
import 'package:aerolinea/services/BiTorresService.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'home_cliente_screen.dart';
import 'mi_perfil_screen.dart';
import 'mis_vuelos_screen.dart';
import 'estadisticas_personales_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

String _miles(int n) => n
    .toString()
    .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => ',');

String _fecha(DateTime d) {
  const meses = [
    'ene', 'feb', 'mar', 'abr', 'may', 'jun',
    'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
  ];
  return '${d.day.toString().padLeft(2, '0')} ${meses[d.month - 1]}';
}

// ---------- Pantalla ----------

class AeraClubScreen extends StatefulWidget {
  const AeraClubScreen({super.key});

  @override
  State<AeraClubScreen> createState() => _AeraClubScreenState();
}

class _AeraClubScreenState extends State<AeraClubScreen> {
  late Future<BiTorresResumen> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = BiTorresService().cargarResumen();
  }

  void _recargar() {
    setState(() {
      _futuro = BiTorresService().cargarResumen();
    });
  }

  void _onBottomNav(BuildContext context, int index) {
    if (index == 3) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MiPerfilScreen()),
      );
    } else if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EstadisticasPersonalesScreen()),
      );
    }
  }

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: FutureBuilder<BiTorresResumen>(
          future: _futuro,
          builder: (context, snap) {
            if (snap.connectionState != ConnectionState.done) {
              return const Center(child: CircularProgressIndicator());
            }
            if (snap.hasError || !snap.hasData) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Text(
                        'No se pudo cargar tu Aera Club.',
                        style: TextStyle(color: LightColors.text, fontSize: 15),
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
            return _contenido(context, snap.data!);
          },
        ),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 3,
        onSelect: (idx) => _onBottomNav(context, idx),
      ),
    );
  }

  Widget _contenido(BuildContext context, BiTorresResumen r) {
    final tieneMeta = r.puntosMeta > 0;

    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      children: [
        // Cabecera móvil
        Row(
          children: [
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const FigmaAsset('arrow_left',
                  size: 22, color: LightColors.text),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Aera Club',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Cada viaje te lleva más lejos',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Card: Nivel y puntos
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${r.nombre} · Nivel ${r.nivel}',
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                _miles(r.puntos),
                style: const TextStyle(
                  color: LightColors.primary,
                  fontSize: 40,
                  fontWeight: FontWeight.w700,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'puntos disponibles · Socio ${r.idSocio}',
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 13,
                  height: 1.4,
                ),
              ),
              if (tieneMeta) ...[
                const SizedBox(height: 14),

                // Barra de progreso al siguiente nivel
                Container(
                  height: 8,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2E9),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: FractionallySizedBox(
                    alignment: Alignment.centerLeft,
                    widthFactor: r.progreso,
                    child: Container(
                      decoration: BoxDecoration(
                        color: LightColors.primary,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${_miles(r.puntos)} / ${_miles(r.puntosMeta)} puntos para nivel ${r.siguienteNivel}',
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Card: Beneficios de tu nivel
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Beneficios de tu nivel',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                '• Acumulación: 1 punto por cada \$10 MXN de tarifa base.\n• Preferencias de asiento guardadas.\n• Acceso anticipado a promociones.',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2E9),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Programa propuesto para el proyecto. Puntos acreditados solo después de volar.',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 12,
                    height: 1.4,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Card: Últimos movimientos
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Últimos movimientos',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              if (r.movimientos.isEmpty)
                const Text(
                  'Aún no tienes vuelos con puntos acreditados.',
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 13,
                    height: 1.4,
                  ),
                )
              else
                ...r.movimientos.map(
                  (m) => Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: _MovementItem(
                      dateAndRoute: '${_fecha(m.fecha)} · ${m.ruta}',
                      points: '+${m.puntos} puntos',
                    ),
                  ),
                ),
              const SizedBox(height: 2),
              const Text(
                'Reglas: canje desde 5,000 puntos; 100 puntos = \$10 MXN. Vigencia: 24 meses desde su emisión. Sin puntos por impuestos ni cancelaciones.',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Acciones
        PrimaryActionButton(
          label: 'Explorar canje de puntos',
          onPressed: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Catálogo de canje disponible próximamente.'),
                backgroundColor: LightColors.primary,
              ),
            );
          },
        ),
        const SizedBox(height: 12),
        PrimaryActionButton(
          label: 'Ver preferencias',
          background: LightColors.surface,
          foreground: LightColors.text,
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}


class _MovementItem extends StatelessWidget {
  const _MovementItem({required this.dateAndRoute, required this.points});

  final String dateAndRoute;
  final String points;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          dateAndRoute,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          points,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.4,
          ),
        ),
      ],
    );
  }
}
