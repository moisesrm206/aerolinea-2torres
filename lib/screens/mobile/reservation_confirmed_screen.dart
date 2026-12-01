import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../services/email_service.dart';
import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'check_in_loader.dart';
import 'estadisticas_personales_screen.dart';
import 'home_cliente_screen.dart';
import 'mi_perfil_screen.dart';
import 'mis_vuelos_screen.dart';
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
    this.passenger = '',
    this.seat = '',
    this.group = '',
    this.flightNumber = '',
    this.route = '',
    this.departureTime = '',
    this.arrivalTime = '',
    this.date = '',
    this.reservationCode = '',
    this.totalPagado = '',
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

  String get _qrPayload {
    final codigo = widget.reservationCode.isNotEmpty
        ? widget.reservationCode
        : widget.reservacionId;
    return 'AERA:$codigo:${widget.reservacionId}:${widget.flightNumber}:${widget.seat}';
  }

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
    if (widget.reservationCode.isEmpty) return;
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

  void _navegarAPestana(BuildContext context, Widget destino) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => destino),
      (route) => false,
    );
  }

  void _abrirCheckInOPase(BuildContext context) {
    if (widget.reservacionId.isEmpty) {
      _navegarAPestana(context, const MisVuelosScreen());
      return;
    }
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CheckInLoader(reservacionId: widget.reservacionId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final correo = _correoUsuario ?? 'correo no disponible';
    final tieneCodigo = widget.reservationCode.isNotEmpty ||
        widget.reservacionId.isNotEmpty;

    return FlowScaffold(
      title: 'Confirmación',
      onBack: () => _goHome(context),
      bottomNavIndex: 1,
      onBottomNavSelect: (index) {
        if (index == 0) {
          _navegarAPestana(context, const HomeClienteScreen());
        } else if (index == 1) {
          _navegarAPestana(context, const MisVuelosScreen());
        } else if (index == 2) {
          _navegarAPestana(context, const EstadisticasPersonalesScreen());
        } else if (index == 3) {
          _navegarAPestana(context, const MiPerfilScreen());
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
                            widget.reservationCode.isEmpty
                                ? '—'
                                : widget.reservationCode,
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
                  if (widget.reservationCode.isNotEmpty)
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
              if (tieneCodigo) ...[
                const SizedBox(height: 16),
                Center(
                  child: QrImageView(
                    data: _qrPayload,
                    version: QrVersions.auto,
                    size: 140,
                    eyeStyle: const QrEyeStyle(
                      eyeShape: QrEyeShape.square,
                      color: Color(0xFF164C3B),
                    ),
                    dataModuleStyle: const QrDataModuleStyle(
                      dataModuleShape: QrDataModuleShape.square,
                      color: Color(0xFF164C3B),
                    ),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Localizador QR de tu reservación',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 11,
                    height: 1.28,
                  ),
                ),
              ],
              const SizedBox(height: 16),
              const Divider(height: 1, color: LightColors.navBorder),
              const SizedBox(height: 16),
              PriceRow(
                'Pasajero',
                widget.passenger.isEmpty ? '—' : widget.passenger,
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              PriceRow(
                'Asiento',
                widget.seat.isEmpty ? '—' : widget.seat,
                labelSize: 14,
                valueSize: 14,
                valueWeight: FontWeight.w600,
              ),
              const SizedBox(height: 16),
              PriceRow(
                'Total pagado',
                widget.totalPagado.isEmpty
                    ? '—'
                    : '${widget.totalPagado} MXN',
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
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    correo,
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.28,
                    ),
                  ),
                  if (_errorCorreo != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      _errorCorreo!,
                      style: const TextStyle(
                        color: Color(0xFFA83042),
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
          label: 'Check-in y pase de abordar QR',
          icon: 'scan_line',
          onPressed: () => _abrirCheckInOPase(context),
        ),
        const SizedBox(height: 10),
        PrimaryActionButton(
          label: 'Ver mi reserva',
          background: LightColors.navIndicator,
          foreground: LightColors.primary,
          onPressed: () => _navegarAPestana(context, const MisVuelosScreen()),
        ),
        const SizedBox(height: 10),
        PrimaryActionButton(
          label: 'Volver al inicio',
          background: LightColors.surface,
          foreground: LightColors.text,
          onPressed: () => _goHome(context),
        ),
        const SizedBox(height: 10),
        const Text(
          'Puedes consultar tu pase electrónico con código QR en Mis vuelos.',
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