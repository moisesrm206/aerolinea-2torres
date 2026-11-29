import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'detalle_reserva_cancelada_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Confirmar cancelación de viaje (Figma node 72:14).
class ConfirmarCancelacionScreen extends StatelessWidget {
  const ConfirmarCancelacionScreen({
    super.key,
    this.reservationCode = 'B4R8N6',
    this.destination = 'Guadalajara',
    this.flightNumber = 'AE 116',
    this.date = 'Dom, 22 nov 2026',
    this.itinerary = 'MEX 10:00 → GDL 11:20',
    this.passenger = 'Valeria Morales',
    this.fare = 'Turista Flex',
    this.paidAmount = r'$3,200 MXN',
    this.cancellationFee = r'$0 MXN',
    this.refundAmount = r'$3,200 MXN',
    this.paymentMethod = 'Visa terminación 4242',
  });

  final String reservationCode;
  final String destination;
  final String flightNumber;
  final String date;
  final String itinerary;
  final String passenger;
  final String fare;
  final String paidAmount;
  final String cancellationFee;
  final String refundAmount;
  final String paymentMethod;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
          children: [
            // Cabecera móvil
            Row(
              children: [
                GestureDetector(
                  onTap: () => Navigator.pop(context),
                  child: const FigmaAsset('arrow_left', size: 22, color: LightColors.text),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        '¿Cancelar este viaje?',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 24,
                          fontWeight: FontWeight.w700,
                          height: 1.4,
                        ),
                      ),
                      SizedBox(height: 2),
                      Text(
                        'Revisa el reembolso antes de confirmar',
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

            // Tarjeta de la reserva
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$destination · $reservationCode',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '$flightNumber · $date\n$itinerary\n$passenger · $fare',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Resumen del reembolso
            BorderCard(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Resumen del reembolso',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 17,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 14),

                  _DataRow(label: 'Importe pagado', value: paidAmount),
                  const SizedBox(height: 12),
                  _DataRow(label: 'Cargo por cancelación', value: cancellationFee),
                  const SizedBox(height: 16),

                  Text(
                    'Recibirás $refundAmount',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '$paymentMethod · 5 a 10 días hábiles después de aprobar la solicitud.',
                    style: const TextStyle(
                      color: LightColors.muted,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),

            // Aviso de advertencia
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: LightColors.warningBackground,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Al confirmar se libera tu asiento y se invalida el ticket de esta reserva. Esta acción no se puede deshacer.',
                style: TextStyle(
                  color: LightColors.warningText,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(height: 12),

            // Texto explicativo
            const Text(
              'La tarifa Flex permite cancelar antes de la salida sin cargo. Enviaremos un comprobante a tu correo.',
              style: TextStyle(
                color: LightColors.muted,
                fontSize: 13,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 24),

            // Acciones
            PrimaryActionButton(
              label: 'Conservar mi viaje',
              background: LightColors.surface,
              foreground: LightColors.text,
              onPressed: () => Navigator.pop(context),
            ),
            const SizedBox(height: 12),
            PrimaryActionButton(
              label: 'Confirmar cancelación',
              background: const Color(0xFFA83042),
              foreground: Colors.white,
              onPressed: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetalleReservaCanceladaScreen(
                      reservationCode: reservationCode,
                      destination: destination,
                      flightNumber: flightNumber,
                      date: date,
                      passenger: passenger,
                      fare: fare,
                      refundAmount: refundAmount,
                      paymentMethod: paymentMethod,
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }
}

class _DataRow extends StatelessWidget {
  const _DataRow({required this.label, required this.value});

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
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          value,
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
