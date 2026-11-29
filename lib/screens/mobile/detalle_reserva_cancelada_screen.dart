import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import '../../widgets/figma_asset.dart';
import 'cancellation_policies_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

/// Pantalla: Detalle de reserva cancelada (Figma node 4:11510).
class DetalleReservaCanceladaScreen extends StatelessWidget {
  const DetalleReservaCanceladaScreen({
    super.key,
    this.reservationCode = 'B4R8N6',
    this.destination = 'Guadalajara',
    this.flightNumber = 'AE 116',
    this.date = 'DOM, 22 NOV 2026',
    this.passenger = 'Valeria Morales',
    this.fare = 'Turista Flex',
    this.paidAmount = r'$3,200 MXN',
    this.cancellationFee = r'$0 MXN',
    this.refundAmount = r'$3,200 MXN',
    this.paymentMethod = 'Visa terminación 4242',
    this.cancellationDate = '17 nov 2026',
    this.voucherCode = 'C-18462',
  });

  final String reservationCode;
  final String destination;
  final String flightNumber;
  final String date;
  final String passenger;
  final String fare;
  final String paidAmount;
  final String cancellationFee;
  final String refundAmount;
  final String paymentMethod;
  final String cancellationDate;
  final String voucherCode;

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
                    children: [
                      const Text(
                        'Detalle de reserva',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 22,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        'Reserva $reservationCode · $destination',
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
            const SizedBox(height: 20),

            // Confirmación de cancelación
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFFE3F2E8),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: const Color(0xFF235A46)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: const [
                      Icon(Icons.check_circle_outline, color: Color(0xFF164C3B), size: 24),
                      SizedBox(width: 10),
                      Text(
                        'Cancelación confirmada',
                        style: TextStyle(
                          color: Color(0xFF164C3B),
                          fontSize: 19,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Cancelaste este viaje el $cancellationDate. Tu reembolso está en proceso y no necesitas hacer nada más.',
                    style: const TextStyle(
                      color: Color(0xFF164C3B),
                      fontSize: 13,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Comprobante de cancelación · $voucherCode',
                    style: const TextStyle(
                      color: Color(0xFF164C3B),
                      fontSize: 11,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tarjeta Itinerario cancelado
            BorderCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$date · $flightNumber',
                        style: const TextStyle(
                          color: LightColors.muted,
                          fontSize: 12,
                          height: 1.28,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: LightColors.dangerBackground,
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Text(
                          'Cancelada',
                          style: TextStyle(
                            color: LightColors.dangerText,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            height: 1.28,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Segmento de vuelo
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            '10:00',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 27,
                              fontWeight: FontWeight.w700,
                              height: 1.28,
                            ),
                          ),
                          Text(
                            'MEX',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              height: 1.28,
                            ),
                          ),
                          Text(
                            'Ciudad de México',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 11,
                              height: 1.28,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        children: const [
                          Text(
                            '1 h 20 min',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 11,
                              height: 1.28,
                            ),
                          ),
                          SizedBox(height: 4),
                          Icon(Icons.flight_takeoff, size: 20, color: LightColors.primary),
                          SizedBox(height: 4),
                          Text(
                            'Directo',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 11,
                              height: 1.28,
                            ),
                          ),
                        ],
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: const [
                          Text(
                            '11:20',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 27,
                              fontWeight: FontWeight.w700,
                              height: 1.28,
                            ),
                          ),
                          Text(
                            'GDL',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 15,
                              fontWeight: FontWeight.w600,
                              height: 1.28,
                            ),
                          ),
                          Text(
                            'Guadalajara',
                            style: TextStyle(
                              color: LightColors.muted,
                              fontSize: 11,
                              height: 1.28,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Divider(color: LightColors.border, height: 1),
                  const SizedBox(height: 14),

                  _DataLine(label: 'Pasajera', value: passenger),
                  const SizedBox(height: 10),
                  _DataLine(label: 'Tarifa', value: fare),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Tarjeta Tu reembolso
            BorderCard(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Tu reembolso',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                    ),
                  ),
                  const SizedBox(height: 14),
                  _DataLine(label: 'Importe pagado', value: paidAmount),
                  const SizedBox(height: 10),
                  _DataLine(label: 'Cargo por cancelación', value: cancellationFee),
                  const SizedBox(height: 14),
                  const Divider(color: LightColors.border, height: 1),
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Total a reembolsar',
                        style: TextStyle(
                          color: LightColors.text,
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                      Text(
                        refundAmount,
                        style: const TextStyle(
                          color: LightColors.text,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          height: 1.28,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      const Icon(Icons.credit_card, size: 20, color: LightColors.primary),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              paymentMethod,
                              style: const TextStyle(
                                color: LightColors.text,
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                height: 1.28,
                              ),
                            ),
                            const Text(
                              'Se verá reflejado en 5 a 10 días hábiles.',
                              style: TextStyle(
                                color: LightColors.muted,
                                fontSize: 12,
                                height: 1.28,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // Gestión de reserva
            Container(
              height: 50,
              width: double.infinity,
              decoration: BoxDecoration(
                color: const Color(0xFFD4E5D9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.cancel_outlined, size: 18, color: LightColors.muted),
                  SizedBox(width: 8),
                  Text(
                    'Cancelar reserva',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Esta opción ya no está disponible: reserva cancelada.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: LightColors.muted,
                fontSize: 11,
                height: 1.28,
              ),
            ),
            const SizedBox(height: 14),

            // Descargar comprobante
            InkWell(
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Descargando comprobante $voucherCode...'),
                    backgroundColor: LightColors.primary,
                  ),
                );
              },
              borderRadius: BorderRadius.circular(12),
              child: Container(
                height: 54,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2E8),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Icon(Icons.download_outlined, size: 19, color: LightColors.primary),
                    SizedBox(width: 10),
                    Text(
                      'Descargar comprobante',
                      style: TextStyle(
                        color: LightColors.primary,
                        fontSize: 15,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Ayuda y políticas
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.headset_mic_outlined, size: 17, color: LightColors.primary),
                SizedBox(width: 7),
                Text(
                  '¿Necesitas ayuda con tu reembolso?',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    height: 1.28,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const CancellationPoliciesScreen()),
                );
              },
              child: const Text(
                'Ver políticas de cancelación y reembolso',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const AppBottomNavigation(selectedIndex: 1),
    );
  }
}

class _DataLine extends StatelessWidget {
  const _DataLine({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 14,
            height: 1.28,
          ),
        ),
        Text(
          value,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 14,
            fontWeight: FontWeight.w500,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}
