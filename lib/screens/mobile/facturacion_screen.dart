import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'datos_fiscales_screen.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Facturación (Figma node 56:2).
class FacturacionScreen extends StatefulWidget {
  const FacturacionScreen({super.key});

  @override
  State<FacturacionScreen> createState() => _FacturacionScreenState();
}

class _FacturacionScreenState extends State<FacturacionScreen> {
  int _activeTab = 0; // 0: Por facturar, 1: Emitidas

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          children: [
            // Encabezado
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const FigmaAsset('arrow_left', size: 22, color: LightColors.text),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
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
                const Icon(Icons.more_vert, size: 22, color: LightColors.text),
              ],
            ),
            const SizedBox(height: 20),

            // Resumen de cabecera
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
                          color: _activeTab == 0 ? LightColors.surface : Colors.transparent,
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
                          'Por facturar · 1',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _activeTab == 0 ? LightColors.primary : LightColors.muted,
                            fontSize: 13,
                            fontWeight: _activeTab == 0 ? FontWeight.w700 : FontWeight.w500,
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
                          color: _activeTab == 1 ? LightColors.surface : Colors.transparent,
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
                          'Emitidas · 2',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: _activeTab == 1 ? LightColors.primary : LightColors.muted,
                            fontSize: 13,
                            fontWeight: _activeTab == 1 ? FontWeight.w700 : FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Tarjeta: Reserva por facturar
            if (_activeTab == 0) ...[
              BorderCard(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'A7K9Q2',
                          style: TextStyle(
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
                    const Text(
                      'Ciudad de México → Cancún',
                      style: TextStyle(
                        color: LightColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      '18 nov 2026 · AE 204 · 1 adulto',
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: const [
                        Text(
                          'Importe pagado',
                          style: TextStyle(
                            color: LightColors.muted,
                            fontSize: 15,
                          ),
                        ),
                        Text(
                          r'$2,850 MXN',
                          style: TextStyle(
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
                            builder: (_) => const DatosFiscalesScreen(
                              reservationCode: 'A7K9Q2',
                              route: 'MEX → CUN',
                              amount: r'$2,850 MXN',
                              flightNumber: 'AE 204',
                              date: '18 nov 2026',
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
            ],

            // Perfil fiscal guardado
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DatosFiscalesScreen()),
                );
              },
              child: BorderCard(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(Icons.person_outline, size: 22, color: LightColors.primary),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Datos fiscales guardados',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 2),
                          Text(
                            'Valeria Morales · Editar datos',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, size: 20, color: LightColors.muted),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Encabezado del historial
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  'Facturas emitidas',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '2 comprobantes',
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Comprobantes anteriores
            BorderCard(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _IssuedInvoiceItem(
                    city: 'Monterrey',
                    amount: r'$3,980 MXN',
                    details: '24 oct 2026 · AER-2026-01582',
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 14),
                    child: Divider(color: LightColors.border, height: 1),
                  ),
                  _IssuedInvoiceItem(
                    city: 'Cancún',
                    amount: r'$4,120 MXN',
                    details: '08 oct 2026 · AER-2026-01431',
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Ayuda de facturación
            const Text(
              '¿Necesitas ayuda con una factura?',
              style: TextStyle(
                color: LightColors.primary,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Los comprobantes se emiten con los datos fiscales que indiques. Importes en pesos mexicanos.',
              style: TextStyle(
                color: LightColors.muted,
                fontSize: 12,
                height: 1.35,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _IssuedInvoiceItem extends StatelessWidget {
  const _IssuedInvoiceItem({
    required this.city,
    required this.amount,
    required this.details,
  });

  final String city;
  final String amount;
  final String details;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              city,
              style: const TextStyle(
                color: LightColors.text,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
            Text(
              amount,
              style: const TextStyle(
                color: LightColors.text,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        const SizedBox(height: 3),
        Text(
          details,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 10),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Descargando factura de $city...'),
                    backgroundColor: LightColors.primary,
                  ),
                );
              },
              child: Row(
                children: const [
                  Icon(Icons.download_outlined, size: 17, color: LightColors.primary),
                  SizedBox(width: 6),
                  Text(
                    'Descargar PDF',
                    style: TextStyle(
                      color: LightColors.primary,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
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
      ],
    );
  }
}
