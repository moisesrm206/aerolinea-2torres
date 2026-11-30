import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../styles/light/light_colors.dart';
import 'cancellation_policies_screen.dart';
import 'payment_processing_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';
import 'widgets/payment_widgets.dart';

/// Pantalla: Pago en efectivo (Figma node 56:466).
class CashPaymentScreen extends StatelessWidget {
  const CashPaymentScreen({
    super.key,
    this.seat = '12A',
    this.flightNumber = 'AE 204',
    this.route = 'MEX → CUN',
    this.date = '18 nov 2026',
    this.totalPrice = '\$2,850',
    this.referenceCode = 'DEMO · 204 2850 12A',
    this.reservacionId,
    this.bookingCode,
  });

  final String seat;
  final String flightNumber;
  final String route;
  final String date;
  final String totalPrice;
  final String referenceCode;
  final String? reservacionId;
  final String? bookingCode;

  void _copyReference(BuildContext context) {
    Clipboard.setData(ClipboardData(text: referenceCode));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Referencia copiada al portapapeles.')),
      );
  }

  void _openPolicies(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const CancellationPoliciesScreen(),
      ),
    );
  }

  void _simulatePayment(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentProcessingScreen(
          methodName: 'Efectivo · Tienda demo',
          seat: seat,
          flightNumber: flightNumber,
          route: route,
          date: date,
          totalPrice: totalPrice,
          reservacionId: reservacionId,
          bookingCode: bookingCode ?? 'A7K9Q2',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Pago en efectivo',
      subtitle: 'Referencia de pago de prueba',
      onBack: () => Navigator.pop(context),
      children: [
        const SimulationNotice(
          badge: 'EFECTIVO · SIMULACIÓN',
          message: 'No pagues esta referencia en una tienda real.',
        ),
        const SizedBox(height: 20),
        const WarningNotice(
          title: 'Pendiente de pago',
          description: 'La referencia está lista; tu pago aún no se ha registrado.',
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'REFERENCIA DE PRUEBA',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                referenceCode,
                style: const TextStyle(
                  color: LightColors.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'A7K9Q2 · $route · $date',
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
                      'Importe exacto',
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 18,
                        height: 1.28,
                      ),
                    ),
                  ),
                  Text(
                    '$totalPrice MXN',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              const Row(
                children: [
                  Expanded(
                    child: Text(
                      'Vigencia de ejemplo',
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 13,
                        height: 1.28,
                      ),
                    ),
                  ),
                  Text(
                    '17 nov · 20:00',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              PrimaryActionButton(
                label: 'Copiar referencia',
                background: LightColors.navIndicator,
                foreground: LightColors.primary,
                icon: 'copy',
                onPressed: () => _copyReference(context),
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              Text(
                'Así funciona el pago en efectivo',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 14),
              _InstructionStep(
                step: '01  Presenta la referencia',
                desc: 'En una tienda de conveniencia del entorno demo.',
              ),
              SizedBox(height: 12),
              _InstructionStep(
                step: '02  Paga el importe indicado',
                desc: '\$2,850 MXN, sin cargos adicionales en esta simulación.',
              ),
              SizedBox(height: 12),
              _InstructionStep(
                step: '03  Espera la confirmación',
                desc: 'La reserva se confirma solo con el pago aprobado.',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
        PrimaryActionButton(
          label: 'Simular pago en efectivo',
          onPressed: () => _simulatePayment(context),
        ),
        const SizedBox(height: 10),
        PrimaryActionButton(
          label: 'Elegir otro método',
          background: LightColors.navIndicator,
          foreground: LightColors.primary,
          onPressed: () => Navigator.pop(context),
        ),
        const SizedBox(height: 12),
        const Text(
          'Una referencia generada no equivale a un pago realizado.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 16),
        CancellationPolicyLink(onTap: () => _openPolicies(context)),
      ],
    );
  }
}

class _InstructionStep extends StatelessWidget {
  const _InstructionStep({required this.step, required this.desc});

  final String step;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          step,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          desc,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}
