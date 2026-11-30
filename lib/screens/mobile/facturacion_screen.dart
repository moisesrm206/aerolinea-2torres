import 'package:flutter/material.dart';

import '../../models/factura.dart';
import '../../services/factura_service.dart';
import '../../services/mis_vuelos_service.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'datos_fiscales_screen.dart';
import 'factura_emitida_screen.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Facturación (Figma node 56:2).
///
/// Muestra las reservaciones del usuario agrupadas en:
/// - **Por facturar**: confirmadas y sin factura embebida.
/// - **Emitidas**: ya tienen factura en `RESERVACIONES.factura`.
class FacturacionScreen extends StatefulWidget {
  const FacturacionScreen({super.key});

  @override
  State<FacturacionScreen> createState() => _FacturacionScreenState();
}

class _FacturacionScreenState extends State<FacturacionScreen> {
  int _activeTab = 0; // 0: Por facturar, 1: Emitidas
  late Future<List<Map<String, dynamic>>> _futuro;
  final _facturaService = FacturaService();
  final _vuelosService = MisVuelosService();

  @override
  void initState() {
    super.initState();
    _futuro = _cargar();
  }

  Future<List<Map<String, dynamic>>> _cargar() async {
    final viajes = await _vuelosService.cargar();
    final out = <Map<String, dynamic>>[];
    for (final v in viajes) {
      if (!v.confirmado) continue;
      final factura = await _facturaService.obtenerFactura(v.idReservacion);
      out.add({'viaje': v, 'factura': factura});
    }
    return out;
  }

  Future<void> _refrescar() async {
    setState(() => _futuro = _cargar());
  }

  List<Map<String, dynamic>> get _porFacturar {
    return _futuroData.where((e) => e['factura'] == null).toList();
  }

  List<Map<String, dynamic>> get _emitidas {
    return _futuroData.where((e) => e['factura'] != null).toList();
  }

  List<Map<String, dynamic>> _futuroData = const [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: RefreshIndicator(
          onRefresh: _refrescar,
          child: FutureBuilder<List<Map<String, dynamic>>>(
            future: _futuro,
            builder: (context, snap) {
              if (snap.connectionState != ConnectionState.done) {
                return const Center(child: CircularProgressIndicator());
              }
              if (snap.hasError) {
                return Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          'No se pudieron cargar las facturas.',
                          style: TextStyle(
                            color: LightColors.text,
                            fontSize: 15,
                          ),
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
              _futuroData = snap.data ?? const [];
              return ListView(
                padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
                children: [
                  // Encabezado
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: const FigmaAsset(
                          'arrow_left',
                          size: 22,
                          color: LightColors.text,
                        ),
                      ),
                      const SizedBox(width: 16),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Facturación',
                              style: TextStyle(
                                color: LightColors.text,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            SizedBox(height: 3),
                            Text(
                              'Tus comprobantes, en un solo lugar',
                              style: TextStyle(
                                color: LightColors.muted,
                                fontSize: 12,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.more_vert,
                        size: 22,
                        color: LightColors.text,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    'Tus viajes, bien documentados.',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Solicita tu factura o descarga tus comprobantes.',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 14,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Tabs de estado de facturas
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE3F2E8),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _activeTab = 0),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: _activeTab == 0
                                    ? LightColors.surface
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: _activeTab == 0
                                    ? [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.04),
                                          blurRadius: 4,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Text(
                                'Por facturar · ${_porFacturar.length}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _activeTab == 0
                                      ? LightColors.primary
                                      : LightColors.muted,
                                  fontSize: 13,
                                  fontWeight: _activeTab == 0
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: GestureDetector(
                            onTap: () => setState(() => _activeTab = 1),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: _activeTab == 1
                                    ? LightColors.surface
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: _activeTab == 1
                                    ? [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.04),
                                          blurRadius: 4,
                                          offset: const Offset(0, 2),
                                        ),
                                      ]
                                    : null,
                              ),
                              child: Text(
                                'Emitidas · ${_emitidas.length}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: _activeTab == 1
                                      ? LightColors.primary
                                      : LightColors.muted,
                                  fontSize: 13,
                                  fontWeight: _activeTab == 1
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  if (_activeTab == 0) ...[
                    if (_porFacturar.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 48),
                          child: Text(
                            'No tienes reservas pendientes de facturar.',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ),
                      )
                    else
                      ..._porFacturar.map(
                        (e) =>
                            _TarjetaPorFacturar(viaje: e['viaje'] as dynamic),
                      ),
                  ] else ...[
                    if (_emitidas.isEmpty)
                      const Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 48),
                          child: Text(
                            'No tienes facturas emitidas aún.',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 14,
                              height: 1.4,
                            ),
                          ),
                        ),
                      )
                    else
                      ..._emitidas.map(
                        (e) => _TarjetaEmitida(
                          viaje: e['viaje'] as dynamic,
                          factura: e['factura'] as Factura?,
                        ),
                      ),
                  ],
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

/// Tarjeta de una reserva lista para facturar.
class _TarjetaPorFacturar extends StatelessWidget {
  const _TarjetaPorFacturar({required this.viaje});

  final dynamic viaje;

  @override
  Widget build(BuildContext context) {
    return BorderCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                viaje.codigo,
                style: const TextStyle(
                  color: LightColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2E8),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Por facturar',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${viaje.origenCiudad.isNotEmpty ? viaje.origenCiudad : viaje.origenCodigo} → '
            '${viaje.destinoCiudad.isNotEmpty ? viaje.destinoCiudad : viaje.destinoCodigo}',
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${viaje.fecha?.toString().split(' ').first ?? viaje.fecha.toString()} · '
            '${viaje.numeroVuelo} · ${viaje.pasajero}',
            style: const TextStyle(color: LightColors.muted, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Importe pagado',
                style: TextStyle(color: LightColors.muted, fontSize: 15),
              ),
              Text(
                '\$${viaje.total.toStringAsFixed(0)} MXN',
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          PrimaryActionButton(
            label: 'Solicitar factura',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DatosFiscalesScreen(
                    reservacionId: viaje.idReservacion,
                    reservationCode: viaje.codigo,
                    route:
                        '${viaje.origenCodigo.isNotEmpty ? viaje.origenCodigo : ''} → ${viaje.destinoCodigo.isNotEmpty ? viaje.destinoCodigo : ''}',
                    amount: '\$${viaje.total.toStringAsFixed(0)} MXN',
                    flightNumber: viaje.numeroVuelo,
                    date: viaje.fecha != null
                        ? '${viaje.fecha.day} ${_mes(viaje.fecha.month)} ${viaje.fecha.year}'
                        : '',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  String _mes(int m) {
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
    return meses[m - 1];
  }
}

/// Tarjeta de una factura ya emitida.
class _TarjetaEmitida extends StatelessWidget {
  const _TarjetaEmitida({required this.viaje, required this.factura});

  final dynamic viaje;
  final Factura? factura;

  @override
  Widget build(BuildContext context) {
    return BorderCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                viaje.codigo,
                style: const TextStyle(
                  color: LightColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2E8),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: const Text(
                  'Emitida',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            '${viaje.origenCiudad.isNotEmpty ? viaje.origenCiudad : viaje.origenCodigo} → '
            '${viaje.destinoCiudad.isNotEmpty ? viaje.destinoCiudad : viaje.destinoCodigo}',
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 18,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            '${factura?.folio ?? 'Sin folio'} · '
            '${factura?.receptorNombre ?? viaje.pasajero}',
            style: const TextStyle(color: LightColors.muted, fontSize: 12),
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Total facturado',
                style: TextStyle(color: LightColors.muted, fontSize: 15),
              ),
              Text(
                '\$${factura?.total.toStringAsFixed(0) ?? viaje.total.toStringAsFixed(0)} MXN',
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          PrimaryActionButton(
            label: 'Ver factura',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => FacturaEmitidaScreen(
                    reservacionId: viaje.idReservacion,
                    reservationCode: viaje.codigo,
                    route:
                        '${viaje.origenCodigo.isNotEmpty ? viaje.origenCodigo : ''} → ${viaje.destinoCodigo.isNotEmpty ? viaje.destinoCodigo : ''}',
                    flightNumber: viaje.numeroVuelo,
                    date: viaje.fecha != null
                        ? '${viaje.fecha.day} ${_mes(viaje.fecha.month)} ${viaje.fecha.year}'
                        : '',
                    total:
                        '\$${factura?.total.toStringAsFixed(0) ?? viaje.total.toStringAsFixed(0)} MXN',
                    folio: factura?.folio ?? '',
                    receiverName: factura?.receptorNombre ?? viaje.pasajero,
                    rfc: factura?.receptorRfc ?? '',
                    cfdiUse: factura?.receptorUsoCfdi ?? '',
                    zipCode: factura?.receptorCodigoPostal ?? '',
                    email: factura?.receptorEmail ?? '',
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  String _mes(int m) {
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
    return meses[m - 1];
  }
}
