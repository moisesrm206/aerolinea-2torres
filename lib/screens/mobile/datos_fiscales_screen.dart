import 'package:flutter/material.dart';

import '../../services/factura_service.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'factura_emitida_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Datos fiscales (Figma node 56:24).
///
/// Con [reservacionId] carga los datos reales de la reservación y guarda la
/// factura embebida en `RESERVACIONES.factura` al emitir. Sin él usa datos de
/// demostración (galería de Figma).
class DatosFiscalesScreen extends StatefulWidget {
  const DatosFiscalesScreen({
    super.key,
    this.reservacionId,
    this.reservationCode = 'A7K9Q2',
    this.route = 'MEX → CUN',
    this.amount = r'$2,850 MXN',
    this.flightNumber = 'AE 204',
    this.date = '18 nov 2026',
  });

  final String? reservacionId;
  final String reservationCode;
  final String route;
  final String amount;
  final String flightNumber;
  final String date;

  @override
  State<DatosFiscalesScreen> createState() => _DatosFiscalesScreenState();
}

class _DatosFiscalesScreenState extends State<DatosFiscalesScreen> {
  late TextEditingController _rfcController;
  late TextEditingController _nameController;
  late TextEditingController _regimenController;
  late TextEditingController _zipController;
  late TextEditingController _cfdiController;
  late TextEditingController _emailController;
  bool _saveForFuture = true;
  bool _emitiendo = false;

  final _facturaService = FacturaService();

  @override
  void initState() {
    super.initState();
    _rfcController = TextEditingController(text: 'MORV900412AB1');
    _nameController = TextEditingController(text: 'VALERIA MORALES');
    _regimenController = TextEditingController(
      text: '612 · Actividad empresarial',
    );
    _zipController = TextEditingController(text: '06700');
    _cfdiController = TextEditingController(text: 'G03 · Gastos en general');
    _emailController = TextEditingController(text: 'valeria.morales@email.com');
  }

  @override
  void dispose() {
    _rfcController.dispose();
    _nameController.dispose();
    _regimenController.dispose();
    _zipController.dispose();
    _cfdiController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _emitir() async {
    if (_emitiendo) return;
    final id = widget.reservacionId;
    if (id == null || id.isEmpty) {
      // Modo demo: ir directo a la pantalla de factura emitida con datos fijos.
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => FacturaEmitidaScreen(
            reservationCode: widget.reservationCode,
            route: widget.route,
            flightNumber: widget.flightNumber,
            date: widget.date,
            total: widget.amount,
            folio: 'AER-2026-01847',
            receiverName: _nameController.text,
            rfc: _rfcController.text,
            cfdiUse: _cfdiController.text,
            zipCode: _zipController.text,
            email: _emailController.text,
          ),
        ),
      );
      return;
    }

    setState(() => _emitiendo = true);
    try {
      await _facturaService.emitir(
        idReservacion: id,
        receptorNombre: _nameController.text.trim(),
        receptorRfc: _rfcController.text.trim(),
        receptorRegimen: _regimenController.text.trim(),
        receptorCodigoPostal: _zipController.text.trim(),
        receptorUsoCfdi: _cfdiController.text.trim(),
        receptorEmail: _emailController.text.trim(),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo emitir la factura: $e'),
          backgroundColor: const Color(0xFFA83042),
        ),
      );
      setState(() => _emitiendo = false);
      return;
    }

    if (!mounted) return;
    setState(() => _emitiendo = false);
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const FacturaEmitidaScreen()),
    );
  }

  void _onEmitirPressed() {
    if (!_emitiendo) _emitir();
  }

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
                        'Datos fiscales',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Reserva ${widget.reservationCode} · ${widget.amount}',
                        style: const TextStyle(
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
            const SizedBox(height: 18),

            // Etapas de facturación
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: const [
                Text(
                  '01  Datos fiscales',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Text(
                  '02  Emisión',
                  style: TextStyle(color: LightColors.muted, fontSize: 12),
                ),
              ],
            ),
            const SizedBox(height: 18),

            // Resumen de la reserva a facturar
            BorderCard(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        widget.route,
                        style: const TextStyle(
                          color: LightColors.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        widget.amount,
                        style: const TextStyle(
                          color: LightColors.text,
                          fontSize: 17,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${widget.date} · ${widget.flightNumber} · ${widget.reservationCode}',
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Formulario de datos fiscales
            const Text(
              '¿A nombre de quién facturamos?',
              style: TextStyle(
                color: LightColors.text,
                fontSize: 19,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 4),
            const Text(
              'Usa los datos de tu constancia de situación fiscal.',
              style: TextStyle(color: LightColors.muted, fontSize: 12),
            ),
            const SizedBox(height: 16),

            _TaxInput(label: 'RFC', controller: _rfcController),
            const SizedBox(height: 12),
            _TaxInput(
              label: 'Nombre o razón social',
              controller: _nameController,
            ),
            const SizedBox(height: 12),
            _TaxInput(
              label: 'Régimen fiscal',
              controller: _regimenController,
              trailing: const Icon(
                Icons.keyboard_arrow_down,
                size: 20,
                color: LightColors.muted,
              ),
            ),
            const SizedBox(height: 12),
            _TaxInput(
              label: 'Código postal fiscal',
              controller: _zipController,
            ),
            const SizedBox(height: 12),
            _TaxInput(
              label: 'Uso de CFDI',
              controller: _cfdiController,
              trailing: const Icon(
                Icons.keyboard_arrow_down,
                size: 20,
                color: LightColors.muted,
              ),
            ),
            const SizedBox(height: 12),
            _TaxInput(
              label: 'Correo de recepción',
              controller: _emailController,
            ),
            const SizedBox(height: 16),

            // Checkbox Guardar perfil fiscal
            GestureDetector(
              onTap: () {
                setState(() {
                  _saveForFuture = !_saveForFuture;
                });
              },
              child: Row(
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: _saveForFuture
                          ? const Color(0xFFE3F2E8)
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(5),
                      border: Border.all(
                        color: _saveForFuture
                            ? LightColors.primary
                            : LightColors.border,
                      ),
                    ),
                    child: _saveForFuture
                        ? const Icon(
                            Icons.check,
                            size: 16,
                            color: LightColors.primary,
                          )
                        : null,
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'Guardar datos para próximas facturas',
                    style: TextStyle(color: LightColors.text, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Aviso antes de emitir
            const Text(
              'Revisa tus datos antes de emitir.',
              style: TextStyle(
                color: LightColors.text,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            const Text(
              'Enviaremos tu factura en PDF al correo indicado.',
              style: TextStyle(color: LightColors.muted, fontSize: 12),
            ),
            const SizedBox(height: 20),

            // Botón emitir
            PrimaryActionButton(
              label: 'Emitir factura · ${widget.amount}',
              onPressed: _emitiendo ? () {} : _onEmitirPressed,
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }
}

class _TaxInput extends StatelessWidget {
  const _TaxInput({
    required this.label,
    required this.controller,
    this.trailing,
  });

  final String label;
  final TextEditingController controller;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: LightColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: LightColors.border),
          ),
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  style: const TextStyle(color: LightColors.text, fontSize: 14),
                  decoration: const InputDecoration(
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              ?trailing,
            ],
          ),
        ),
      ],
    );
  }
}
