import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../services/email_service.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Confirmación final de la reservación.
///
/// Envía un correo real al usuario autenticado por SMTP directo (Gmail)
/// y marca `correo_enviado` en el documento de la reservación.
class ReservationConfirmedScreen extends StatefulWidget {
  const ReservationConfirmedScreen({
    super.key,
    this.reservacionId = '',
    this.passenger = 'Valeria Morales',
    this.seat = '12A',
    this.group = 'Grupo 3',
    this.flightNumber = 'AE 204',
    this.route = 'Ciudad de México → Cancún',
    this.departureTime = '10:30',
    this.arrivalTime = '13:45',
    this.date = '18 nov 2026',
    this.reservationCode = 'A7K9Q2',
    this.totalPagado = '\$2,850 MXN',
  });

  final String reservacionId;
  final String passenger;
  final String seat;
  final String group;
  final String flightNumber;
  final String route;
  final String departureTime;
  final String arrivalTime;
  final String date;
  final String reservationCode;
  final String totalPagado;

  @override
  State<ReservationConfirmedScreen> createState() =>
      _ReservationConfirmedScreenState();
}

class _ReservationConfirmedScreenState
    extends State<ReservationConfirmedScreen> {
  String? _correoUsuario;
  bool _enviandoCorreo = false;
  bool _correoEnviado = false;
  String? _errorCorreo;

  final _emailService = EmailService();

  @override
  void initState() {
    super.initState();
    _cargarCorreo();
  }

  Future<void> _cargarCorreo() async {
    final user = FirebaseAuth.instance.currentUser;
    if (!mounted) return;
    setState(() {
      _correoUsuario = user?.email;
    });
    await _enviarCorreoConfirmacion();
  }

  /// Envía el correo de confirmación y marca la reservación.
  Future<void> _enviarCorreoConfirmacion() async {
    if (_enviandoCorreo) return;
    final correo = _correoUsuario;
    if (correo == null || correo.isEmpty) {
      if (mounted) {
        setState(() {
          _errorCorreo = 'No se encontró el correo del usuario autenticado.';
          _enviandoCorreo = false;
        });
      }
      return;
    }

    setState(() => _enviandoCorreo = true);

    final ok = await _emailService.enviarConfirmacionReserva(
      reservacionId: widget.reservacionId,
      correoDestino: correo,
      nombrePasajero: widget.passenger,
      codigoReserva: widget.reservationCode,
      vueloNumero: widget.flightNumber,
      ruta: widget.route,
      fecha: widget.date,
      asiento: widget.seat,
      totalPagado: widget.totalPagado,
    );

    if (!mounted) return;
    setState(() {
      _enviandoCorreo = false;
      _correoEnviado = ok;
      if (!ok) {
        _errorCorreo = 'No se pudo enviar el correo de confirmación.';
      }
    });
  }

  void _copyCode(BuildContext context) {
    Clipboard.setData(ClipboardData(text: widget.reservationCode));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Código de reserva copiado.')),
      );
  }

  void _goHome(BuildContext context) {
    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    final correo = _correoUsuario ?? 'correo no disponible';

    return FlowScaffold(
      title: 'Confirmación',
      onBack: () => Navigator.pop(context),
      bottomNavIndex: 1,
      onBottomNavSelect: (index) {
        if (index == 0) {
          _goHome(context);
        } else {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              const SnackBar(content: Text('Sección disponible próximamente.')),
            );
        }
      },
      children: [
        const BookingProgress(active: 2),
        const SizedBox(height: 20),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Column(
            children: [
              Container(
                width: 68,
                height: 68,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: LightColors.navIndicator,
                  border: Border.all(color: LightColors.borderStrong),
                ),
                child: const Center(
                  child: FigmaAsset(
                    'check',
                    size: 34,
                    color: LightColors.primary,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                '¡Reserva confirmada!',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Tu reservación y pago de prueba fueron registrados.\n'
                'Revisa aquí los datos de tu viaje.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 14,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'CÓDIGO DE RESERVA',
                          style: TextStyle(
                            color: LightColors.muted,
                            fontSize: 11,
                            height: 1.28,
                          ),
                        ),
                        const SizedBox(height: 4),
                        FittedBox(
                          fit: BoxFit.scaleDown,
                          alignment: Alignment.centerLeft,
                          child: Text(
                            widget.reservationCode,
                            style: const TextStyle(
                              color: LightColors.primary,
                              fontSize: 29,
                              fontWeight: FontWeight.w700,
                              height: 1.28,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTap: () => _copyCode(context),
                    child: const SizedBox(
                      width: 22,
                      height: 22,
                      child: FigmaAsset('copy', size: 22),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Divider(height: 1, color: LightColors.navBorder),
              const SizedBox(height: 16),
              PriceRow(
                'Pasajera',
                widget.passenger,
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              PriceRow(
                'Asiento',
                widget.seat,
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              PriceRow(
                'Total pagado',
                widget.totalPagado,
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        FlightSummaryCard(
          date: widget.date,
          flightNumber: widget.flightNumber,
          departure: widget.departureTime,
          arrival: widget.arrivalTime,
        ),
        const SizedBox(height: 20),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const FigmaAsset('mail_check', size: 22),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _enviandoCorreo
                        ? 'Enviando itinerario a tu correo...'
                        : _correoEnviado
                        ? 'Tu itinerario ya está en tu correo'
                        : 'Tu itinerario se enviará a tu correo',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    correo,
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.28,
                    ),
                  ),
                  if (_errorCorreo != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      _errorCorreo!,
                      style: TextStyle(
                        color: const Color(0xFFA83042),
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),
        PrimaryActionButton(
          label: 'Ver mi reserva',
          onPressed: () => _goHome(context),
        ),
        const SizedBox(height: 10),
        PrimaryActionButton(
          label: 'Volver al inicio',
          background: LightColors.navIndicator,
          foreground: LightColors.primary,
          onPressed: () => _goHome(context),
        ),
        const SizedBox(height: 10),
        const Text(
          'Documentación disponible el 17 nov a las 10:30.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: LightColors.muted,
            fontSize: 11,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}
