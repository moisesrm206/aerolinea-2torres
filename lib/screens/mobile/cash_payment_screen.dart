import 'package:aerolinea/models/ReservacionResumen.dart';
import 'package:aerolinea/screens/mobile/widgets/reservation_flow_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../styles/light/light_colors.dart';
import 'cancellation_policies_screen.dart';
import 'payment_processing_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/payment_widgets.dart';

/// Pantalla: Pago en efectivo (Figma node 56:466).
class CashPaymentScreen extends StatelessWidget {
  const CashPaymentScreen({super.key, required this.reservacionId});

  final String reservacionId;

  String _referencia(ReservacionResumen r) =>
      'DEMO · ${r.vueloNumero.replaceAll(' ', '')} ${r.total.round()} ${r.asiento}';

  /// Vigencia de ejemplo: 24 horas desde que se abre la pantalla.
  String _vigencia() {
    const meses = [
      'ene', 'feb', 'mar', 'abr', 'may', 'jun',
      'jul', 'ago', 'sep', 'oct', 'nov', 'dic',
    ];
    final d = DateTime.now().add(const Duration(hours: 24));
    final hh = d.hour.toString().padLeft(2, '0');
    final mm = d.minute.toString().padLeft(2, '0');
    return '${d.day} ${meses[d.month - 1]} · $hh:$mm';
  }

  void _copyReference(BuildContext context, ReservacionResumen r) {
    Clipboard.setData(ClipboardData(text: _referencia(r)));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(content: Text('Referencia copiada al portapapeles.')),
      );
  }

  void _openPolicies(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CancellationPoliciesScreen()),
    );
  }

  void _simulatePayment(BuildContext context, ReservacionResumen r) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentProcessingScreen(
          reservacionId: r.id,
          methodName: 'Efectivo · Tienda demo',
          method: PaymentMethod.cash,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReservacionFlowScaffold(
      reservacionId: reservacionId,
      title: 'Pago en efectivo',
      subtitle: (_) => 'Referencia de pago de prueba',
      builder: (context, r) {
        final total = formatoMXN(r.total);
        return [
          const SimulationNotice(
            badge: 'EFECTIVO · SIMULACIÓN',
            message: 'No pagues esta referencia en una tienda real.',
          ),
          const SizedBox(height: 20),
          const WarningNotice(
            title: 'Pendiente de pago',
            description:
                'La referencia está lista; tu pago aún no se ha registrado.',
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
                  _referencia(r),
                  style: const TextStyle(
                    color: LightColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${r.codigo} · ${r.ruta} · ${r.fecha}',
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
                      '$total MXN',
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
                Row(
                  children: [
                    const Expanded(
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
                      _vigencia(),
                      style: const TextStyle(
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
                  onPressed: () => _copyReference(context, r),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'Así funciona el pago en efectivo',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 14),
                const _InstructionStep(
                  step: '01  Presenta la referencia',
                  desc: 'En una tienda de conveniencia del entorno demo.',
                ),
                const SizedBox(height: 12),
                _InstructionStep(
                  step: '02  Paga el importe indicado',
                  desc: '$total MXN, sin cargos adicionales en esta simulación.',
                ),
                const SizedBox(height: 12),
                const _InstructionStep(
                  step: '03  Espera la confirmación',
                  desc: 'La reserva se confirma solo con el pago aprobado.',
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          PrimaryActionButton(
            label: 'Simular pago en efectivo',
            onPressed: () => _simulatePayment(context, r),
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
        ];
      },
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