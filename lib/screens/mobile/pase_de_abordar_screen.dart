import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';

/// Pantalla: Pase de abordar electrónico (Figma node 4:11603).
class PaseDeAbordarScreen extends StatelessWidget {
  const PaseDeAbordarScreen({
    super.key,
    this.passenger = 'Valeria Morales',
    this.flightNumber = 'AE 204',
    this.date = '18 NOV 2026',
    this.bookingCode = 'A7K9Q2',
    this.originCode = 'MEX',
    this.originCity = 'Ciudad de México',
    this.destinationCode = 'CUN',
    this.destinationCity = 'Cancún',
    this.departureTime = '10:30',
    this.arrivalTime = '13:45',
    this.duration = '2 h 15 min',
    this.terminal = '2',
    this.gate = '12',
    this.seat = '12A',
    this.group = '3',
    this.boardingTime = '09:50',
    this.gateCloseTime = '10:10',
    this.codigoQr = '',
  });

  final String passenger;
  final String flightNumber;
  final String date;
  final String bookingCode;
  final String originCode;
  final String originCity;
  final String destinationCode;
  final String destinationCity;
  final String departureTime;
  final String arrivalTime;
  final String duration;
  final String terminal;
  final String gate;
  final String seat;
  final String group;
  final String boardingTime;
  final String gateCloseTime;

  /// Contenido real del QR emitido en el check-in. Si está vacío, se
  /// reconstruye con los datos del vuelo (modo demostración).
  final String codigoQr;

  String get _qrData => codigoQr.isNotEmpty
      ? codigoQr
      : 'AERA:$bookingCode:$flightNumber:$originCode-$destinationCode:$seat';

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Pase de abordar',
      subtitle: 'Listo para tu próxima historia',
      onBack: () => Navigator.pop(context),
      children: [
        // Tarjeta boleto electrónico
        Container(
          decoration: BoxDecoration(
            color: LightColors.surface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: LightColors.borderStrong),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Barra superior de la aerolínea
              Container(
                height: 66,
                padding: const EdgeInsets.symmetric(horizontal: 22),
                decoration: const BoxDecoration(
                  color: Color(0xFF164C3B),
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(22),
                    topRight: Radius.circular(22),
                  ),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: const [
                        FigmaAsset('plane', size: 22, color: Colors.white),
                        SizedBox(width: 8),
                        Text(
                          'aera',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            letterSpacing: -0.5,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      '$flightNumber · $date',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),

              // Cuerpo del boleto
              Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Pasajero y estado
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'PASAJERA',
                              style: TextStyle(
                                color: LightColors.muted,
                                fontSize: 10,
                                fontWeight: FontWeight.w500,
                                height: 1.28,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              passenger,
                              style: const TextStyle(
                                color: LightColors.primary,
                                fontSize: 19,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                          decoration: BoxDecoration(
                            color: LightColors.navIndicator,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: const Text(
                            'Lista para volar',
                            style: TextStyle(
                              color: LightColors.primary,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              height: 1.28,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),

                    // Itinerario
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              departureTime,
                              style: const TextStyle(
                                color: LightColors.primary,
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            Text(
                              originCode,
                              style: const TextStyle(
                                color: LightColors.primary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            Text(
                              originCity,
                              style: const TextStyle(
                                color: LightColors.muted,
                                fontSize: 11,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              duration,
                              style: const TextStyle(
                                color: LightColors.muted,
                                fontSize: 11,
                                height: 1.28,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Row(
                              children: [
                                Container(width: 24, height: 1, color: LightColors.navBorder),
                                const SizedBox(width: 4),
                                const FigmaAsset('plane', size: 18),
                                const SizedBox(width: 4),
                                Container(width: 24, height: 1, color: LightColors.navBorder),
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
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              arrivalTime,
                              style: const TextStyle(
                                color: LightColors.primary,
                                fontSize: 28,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            Text(
                              destinationCode,
                              style: const TextStyle(
                                color: LightColors.primary,
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                                height: 1.28,
                              ),
                            ),
                            Text(
                              destinationCity,
                              style: const TextStyle(
                                color: LightColors.muted,
                                fontSize: 11,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 20),
                    const Divider(height: 1, color: LightColors.navBorder),
                    const SizedBox(height: 18),

                    // Datos de embarque (Terminal, Puerta, Asiento, Grupo)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        _BoardingDataCol(label: 'TERMINAL', value: terminal),
                        _BoardingDataCol(label: 'PUERTA', value: gate),
                        _BoardingDataCol(label: 'ASIENTO', value: seat),
                        _BoardingDataCol(label: 'GRUPO', value: group),
                      ],
                    ),
                    const SizedBox(height: 18),

                    // Horario de abordaje y cierre
                    Container(
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        color: LightColors.navIndicator,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: LightColors.borderStrong),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Inicio de abordaje',
                                style: TextStyle(
                                  color: LightColors.primary,
                                  fontSize: 11,
                                  height: 1.28,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                boardingTime,
                                style: const TextStyle(
                                  color: LightColors.primary,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w700,
                                  height: 1.28,
                                ),
                              ),
                            ],
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              const Text(
                                'Cierre de puerta',
                                style: TextStyle(
                                  color: LightColors.primary,
                                  fontSize: 11,
                                  height: 1.28,
                                ),
                              ),
                              const SizedBox(height: 3),
                              Text(
                                gateCloseTime,
                                style: const TextStyle(
                                  color: LightColors.primary,
                                  fontSize: 21,
                                  fontWeight: FontWeight.w700,
                                  height: 1.28,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Línea de corte / perforación
              Row(
                children: [
                  for (var i = 0; i < 24; i++) ...[
                    Expanded(
                      child: Container(
                        height: 1,
                        color: i.isEven ? LightColors.navBorder : Colors.transparent,
                      ),
                    ),
                  ],
                ],
              ),

              // Código QR de acceso
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 16, 22, 22),
                child: Column(
                  children: [
                    Center(
                      child: QrImageView(
                        data: _qrData,
                        version: QrVersions.auto,
                        size: 180,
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
                    const SizedBox(height: 12),
                    Text(
                      '$bookingCode · $originCode → $destinationCode · $seat',
                      style: const TextStyle(
                        color: LightColors.primary,
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Muestra este código al abordar.\nDisponible sin conexión.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // Botón Google Wallet
        PrimaryActionButton(
          label: 'Guardar en Google Wallet',
          background: LightColors.navIndicator,
          foreground: LightColors.primary,
          onPressed: () {
            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(
                const SnackBar(content: Text('Guardado en Google Wallet.')),
              );
          },
        ),
        const SizedBox(height: 14),

        // Recordatorio
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: const [
            FigmaAsset('x', size: 16, color: LightColors.muted),
            SizedBox(width: 8),
            Expanded(
              child: Text(
                'Lleva tu identificación oficial. Revisa las pantallas del aeropuerto por posibles cambios de puerta.',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 12,
                  height: 1.28,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _BoardingDataCol extends StatelessWidget {
  const _BoardingDataCol({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 10,
            fontWeight: FontWeight.w500,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: LightColors.primary,
            fontSize: 25,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}
