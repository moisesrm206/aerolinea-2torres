import 'package:flutter/material.dart';

import '../../services/factura_service.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

const _meses = [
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

/// Pantalla: Factura emitida (Figma node 56:46).
///
/// Con [reservacionId] lee la factura embebida en `RESERVACIONES.factura`.
/// Sin él usa datos de demostración (galería de Figma).
class FacturaEmitidaScreen extends StatefulWidget {
  const FacturaEmitidaScreen({
    super.key,
    this.reservacionId,
    this.reservationCode = 'A7K9Q2',
    this.route = 'MEX → CUN',
    this.flightNumber = 'AE 204',
    this.date = '18 nov 2026',
    this.total = r'$2,850 MXN',
    this.folio = 'AER-2026-01847',
    this.receiverName = 'VALERIA MORALES',
    this.rfc = 'MORV900412AB1',
    this.cfdiUse = 'G03 · Gastos en general',
    this.zipCode = '06700',
    this.email = 'valeria.morales@email.com',
  });

  final String? reservacionId;
  final String reservationCode;
  final String route;
  final String flightNumber;
  final String date;
  final String total;
  final String folio;
  final String receiverName;
  final String rfc;
  final String cfdiUse;
  final String zipCode;
  final String email;

  @override
  State<FacturaEmitidaScreen> createState() => _FacturaEmitidaScreenState();
}

class _FacturaEmitidaScreenState extends State<FacturaEmitidaScreen> {
  dynamic _factura;
  bool _cargando = true;

  final _facturaService = FacturaService();

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  Future<void> _cargar() async {
    final id = widget.reservacionId;
    if (id == null || id.isEmpty) {
      if (mounted) setState(() => _cargando = false);
      return;
    }
    try {
      final f = await _facturaService.obtenerFactura(id);
      if (mounted) {
        setState(() {
          _factura = f;
          _cargando = false;
        });
      }
    } catch (e) {
      if (mounted) setState(() => _cargando = false);
    }
  }

  String _dinero(double v) {
    final entero = v.truncate().toString().replaceAllMapped(
      RegExp(r'\B(?=(\d{3})+(?!\d))'),
      (_) => ',',
    );
    final dec = v - v.truncate();
    final texto = dec == 0
        ? entero
        : '$entero.${(dec * 100).round().toString().padLeft(2, '0')}';
    return '\$$texto MXN';
  }

  String _fechaCorta(DateTime? d) =>
      d == null ? '' : '${d.day} ${_meses[d.month - 1]} ${d.year}';

  @override
  Widget build(BuildContext context) {
    final f = _factura;
    final real =
        widget.reservacionId != null &&
        widget.reservacionId!.isNotEmpty &&
        !_cargando;
    final folio = real && f != null ? f.folio : widget.folio;
    final totalTxt = real && f != null ? _dinero(f.total) : widget.total;
    final receiverName = real && f != null
        ? f.receptorNombre
        : widget.receiverName;
    final rfc = real && f != null ? f.receptorRfc : widget.rfc;
    final cfdiUse = real && f != null ? f.receptorUsoCfdi : widget.cfdiUse;
    final zipCode = real && f != null ? f.receptorCodigoPostal : widget.zipCode;
    final email = real && f != null ? f.receptorEmail : widget.email;
    final fecha = real && f != null ? _fechaCorta(f.fechaEmision) : widget.date;

    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: _cargando
            ? const Center(child: CircularProgressIndicator())
            : ListView(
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
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Tu factura',
                              style: TextStyle(
                                color: LightColors.text,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            const SizedBox(height: 3),
                            Text(
                              'Reserva ${widget.reservationCode} · ${widget.route}',
                              style: const TextStyle(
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
                  const SizedBox(height: 24),

                  // Emisión completada
                  Column(
                    children: [
                      Container(
                        width: 68,
                        height: 68,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F2E8),
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: const Color(0xFF235A46),
                            width: 1.5,
                          ),
                        ),
                        child: const Icon(
                          Icons.check,
                          size: 34,
                          color: LightColors.primary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      const Text(
                        'Tu factura está lista',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 27,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Descarga tus comprobantes o consúltalos\ncuando los necesites.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 14,
                          height: 1.35,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // Comprobante de facturación
                  BorderCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'aera',
                              style: TextStyle(
                                color: LightColors.text,
                                fontSize: 25,
                                fontWeight: FontWeight.w700,
                                letterSpacing: -0.5,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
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
                        const SizedBox(height: 14),
                        const Text(
                          'FOLIO DE FACTURA',
                          style: TextStyle(
                            color: LightColors.muted,
                            fontSize: 11,
                            fontWeight: FontWeight.w500,
                            letterSpacing: 0.5,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          folio,
                          style: const TextStyle(
                            color: LightColors.primary,
                            fontSize: 23,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 14),
                        _InvoiceRow(
                          label: 'Reserva',
                          value: widget.reservationCode,
                        ),
                        const SizedBox(height: 10),
                        _InvoiceRow(
                          label: 'Vuelo',
                          value: '${widget.flightNumber} · ${widget.route}',
                        ),
                        const SizedBox(height: 10),
                        _InvoiceRow(label: 'Salida', value: fecha),
                        const SizedBox(height: 14),
                        const Divider(color: LightColors.border, height: 1),
                        const SizedBox(height: 14),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'Total facturado',
                              style: TextStyle(
                                color: LightColors.muted,
                                fontSize: 14,
                              ),
                            ),
                            Text(
                              totalTxt,
                              style: const TextStyle(
                                color: LightColors.text,
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Receptor de la factura
                  BorderCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Datos del receptor',
                          style: TextStyle(
                            color: LightColors.text,
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          receiverName,
                          style: const TextStyle(
                            color: LightColors.text,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'RFC: $rfc',
                          style: const TextStyle(
                            color: LightColors.muted,
                            fontSize: 12,
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          '$cfdiUse  ·  CP $zipCode',
                          style: const TextStyle(
                            color: LightColors.muted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Descargar PDF
                  InkWell(
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Descargando factura $folio.pdf...'),
                          backgroundColor: LightColors.primary,
                        ),
                      );
                    },
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      height: 54,
                      decoration: BoxDecoration(
                        color: const Color(0xFFE3F2E8),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.download_outlined,
                            size: 18,
                            color: LightColors.primary,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'PDF',
                            style: TextStyle(
                              color: LightColors.primary,
                              fontSize: 15,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 18),

                  // Notificación de correo
                  Row(
                    children: [
                      const Icon(
                        Icons.mark_email_read_outlined,
                        size: 22,
                        color: LightColors.primary,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'También la enviamos a tu correo',
                              style: TextStyle(
                                color: LightColors.text,
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              email,
                              style: const TextStyle(
                                color: LightColors.muted,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 18),

                  // Botón Reenviar al correo
                  PrimaryActionButton(
                    label: 'Reenviar al correo',
                    background: const Color(0xFFE3F2E8),
                    foreground: LightColors.primary,
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Factura reenviada a $email'),
                          backgroundColor: LightColors.primary,
                        ),
                      );
                    },
                  ),
                  const SizedBox(height: 12),

                  // Botón Volver a facturación
                  PrimaryActionButton(
                    label: 'Volver a facturación',
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }
}

class _InvoiceRow extends StatelessWidget {
  const _InvoiceRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(color: LightColors.muted, fontSize: 14),
        ),
        Text(
          value,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 14,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}
