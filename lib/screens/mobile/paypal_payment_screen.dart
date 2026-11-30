import 'package:aerolinea/models/ReservacionResumen.dart';
import 'package:aerolinea/screens/mobile/widgets/reservation_flow_scaffold.dart';
import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'cancellation_policies_screen.dart';
import 'payment_processing_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/payment_widgets.dart';


/// Pantalla: Pago con PayPal (Figma node 61:2).
class PayPalPaymentScreen extends StatelessWidget {
  const PayPalPaymentScreen({super.key, required this.reservacionId});

  final String reservacionId;

  void _openPolicies(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CancellationPoliciesScreen()),
    );
  }

  void _simulatePayPal(BuildContext context, ReservacionResumen r) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentProcessingScreen(
          reservacionId: r.id,
          methodName: 'PayPal · Cuenta demo',
          method: PaymentMethod.paypal,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReservacionFlowScaffold(
      reservacionId: reservacionId,
      title: 'Pago con PayPal',
      subtitle: (r) => '${r.ruta} · ${formatoMXN(r.total)} MXN',
      builder: (context, r) {
        final total = formatoMXN(r.total);
        return [
          const SimulationNotice(
            badge: 'PAYPAL · SIMULACIÓN',
            message: 'No se abrirá sesión ni se realizarán cargos reales.',
          ),
          const SizedBox(height: 20),
          const Text(
            'Elige cómo pagar',
            style: TextStyle(
              color: LightColors.text,
              fontSize: 19,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 12),
          PaymentMethodSelector(
            selectedMethod: PaymentMethod.paypal,
            onSelect: (method) {
              if (method != PaymentMethod.paypal) {
                Navigator.pop(context);
              }
            },
          ),
          const SizedBox(height: 20),
          const BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  'PayPal',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Paga con tu cuenta PayPal',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  'En la app real, autorizarías el pago en PayPal y después regresarías a Aera.',
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 14,
                    height: 1.28,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'Aquí no se solicitan correo, contraseña ni datos de tu cuenta PayPal.',
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 13,
                    height: 1.28,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          BorderCard(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  r.ruta,
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${r.fecha} · ${r.vueloNumero} · Asiento ${r.asiento}',
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Total a autorizar',
                        style: TextStyle(
                          color: LightColors.muted,
                          fontSize: 14,
                          height: 1.28,
                        ),
                      ),
                    ),
                    Text(
                      '$total MXN',
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 18,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '01  Revisa el importe de tu reserva.',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 13,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '02  Simula la autorización con PayPal.',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 13,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '03  Confirma la reserva solo si el pago se aprueba.',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 13,
                  height: 1.28,
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          PrimaryActionButton(
            label: 'Simular pago con PayPal',
            onPressed: () => _simulatePayPal(context, r),
          ),
          const SizedBox(height: 10),
          PrimaryActionButton(
            label: 'Elegir otro método',
            background: LightColors.navIndicator,
            foreground: LightColors.primary,
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 16),
          CancellationPolicyLink(onTap: () => _openPolicies(context)),
        ];
      },
    );
  }
}