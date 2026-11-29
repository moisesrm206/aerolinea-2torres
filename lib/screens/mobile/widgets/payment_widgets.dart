import 'package:flutter/material.dart';

import '../../../styles/light/light_colors.dart';
import 'flight_flow_widgets.dart';

/// Aviso de simulación o demostración utilizado en el flujo de pagos.
class SimulationNotice extends StatelessWidget {
  const SimulationNotice({
    super.key,
    required this.badge,
    required this.message,
    this.backgroundColor = LightColors.navIndicator,
    this.badgeColor = LightColors.primary,
    this.messageColor = LightColors.muted,
  });

  final String badge;
  final String message;
  final Color backgroundColor;
  final Color badgeColor;
  final Color messageColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            badge,
            style: TextStyle(
              color: badgeColor,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            message,
            style: TextStyle(
              color: messageColor,
              fontSize: 12,
              fontWeight: FontWeight.w400,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

/// Aviso de estado o advertencia (amarillo/ámbar) para estados pendientes.
class WarningNotice extends StatelessWidget {
  const WarningNotice({
    super.key,
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LightColors.warningBackground,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              color: LightColors.warningText,
              fontSize: 16,
              fontWeight: FontWeight.w700,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            description,
            style: const TextStyle(
              color: LightColors.warningText,
              fontSize: 13,
              fontWeight: FontWeight.w400,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

/// Etapas del flujo de pago (Asiento ✓ · Pago · Confirmación).
class PaymentStagesHeader extends StatelessWidget {
  const PaymentStagesHeader({
    super.key,
    this.currentStage = 1, // 0: Asiento, 1: Pago, 2: Confirmación
  });

  final int currentStage;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Text(
            currentStage > 0 ? 'Asiento ✓' : 'Asiento',
            style: TextStyle(
              color: currentStage >= 0 ? LightColors.primary : LightColors.muted,
              fontSize: 12,
              fontWeight: currentStage == 0 ? FontWeight.w700 : FontWeight.w500,
              height: 1.28,
            ),
          ),
        ),
        Expanded(
          child: Text(
            'Pago',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: currentStage >= 1 ? LightColors.primary : LightColors.muted,
              fontSize: 12,
              fontWeight: currentStage == 1 ? FontWeight.w700 : FontWeight.w500,
              height: 1.28,
            ),
          ),
        ),
        Expanded(
          child: Text(
            'Confirmación',
            textAlign: TextAlign.right,
            style: TextStyle(
              color: currentStage == 2 ? LightColors.primary : LightColors.muted,
              fontSize: 12,
              fontWeight: currentStage == 2 ? FontWeight.w700 : FontWeight.w400,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}

enum PaymentMethod { card, cash, transfer, paypal }

/// Selector de 4 métodos de pago (Tarjeta, Efectivo, Transferencia, PayPal).
class PaymentMethodSelector extends StatelessWidget {
  const PaymentMethodSelector({
    super.key,
    required this.selectedMethod,
    required this.onSelect,
  });

  final PaymentMethod selectedMethod;
  final ValueChanged<PaymentMethod> onSelect;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: LightColors.navIndicator,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: _MethodItem(
                  label: 'Tarjeta',
                  isSelected: selectedMethod == PaymentMethod.card,
                  onTap: () => onSelect(PaymentMethod.card),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _MethodItem(
                  label: 'Efectivo',
                  isSelected: selectedMethod == PaymentMethod.cash,
                  onTap: () => onSelect(PaymentMethod.cash),
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              Expanded(
                child: _MethodItem(
                  label: 'Transferencia',
                  isSelected: selectedMethod == PaymentMethod.transfer,
                  onTap: () => onSelect(PaymentMethod.transfer),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: _MethodItem(
                  label: 'PayPal',
                  isSelected: selectedMethod == PaymentMethod.paypal,
                  onTap: () => onSelect(PaymentMethod.paypal),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _MethodItem extends StatelessWidget {
  const _MethodItem({
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        height: 44,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(horizontal: 10),
        decoration: BoxDecoration(
          color: isSelected ? LightColors.accent : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: isSelected ? LightColors.text : LightColors.muted,
            fontSize: 13,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
            height: 1.28,
          ),
        ),
      ),
    );
  }
}

/// Resumen breve del vuelo a pagar.
class PaymentFlightCard extends StatelessWidget {
  const PaymentFlightCard({
    super.key,
    this.route = 'MEX → CUN',
    this.total = '\$2,850 MXN',
    this.details = '18 nov 2026 · AE 204 · Asiento 12A',
  });

  final String route;
  final String total;
  final String details;

  @override
  Widget build(BuildContext context) {
    return BorderCard(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  route,
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 21,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
              ),
              Text(
                total,
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            details,
            style: const TextStyle(
              color: LightColors.muted,
              fontSize: 12,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

/// Campo de entrada de solo lectura/demo estilizado según Figma.
class DemoInputField extends StatelessWidget {
  const DemoInputField({
    super.key,
    required this.label,
    required this.value,
  });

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
            fontWeight: FontWeight.w500,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          height: 48,
          alignment: Alignment.centerLeft,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: LightColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: LightColors.border),
          ),
          child: Text(
            value,
            style: const TextStyle(
              color: LightColors.text,
              fontSize: 15,
              fontWeight: FontWeight.w400,
              height: 1.28,
            ),
          ),
        ),
      ],
    );
  }
}

/// Desglose de importe: Tarifa base, TUA e impuestos, Total.
class PaymentPriceBreakdown extends StatelessWidget {
  const PaymentPriceBreakdown({
    super.key,
    this.baseFare = '\$2,150',
    this.taxes = '\$700',
    this.total = '\$2,850 MXN',
  });

  final String baseFare;
  final String taxes;
  final String total;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PriceRow('Tarifa base', baseFare, labelSize: 14, valueSize: 14, valueWeight: FontWeight.w600),
        const SizedBox(height: 10),
        PriceRow('TUA e impuestos', taxes, labelSize: 14, valueSize: 14, valueWeight: FontWeight.w600),
        const SizedBox(height: 10),
        PriceRow('Total a pagar', total, labelSize: 18, valueSize: 18, bold: true),
      ],
    );
  }
}

/// Enlace de políticas de cancelación y reembolso.
class CancellationPolicyLink extends StatelessWidget {
  const CancellationPolicyLink({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: const Center(
        child: Text(
          'Ver políticas de cancelación y reembolso',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: LightColors.primary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
            height: 1.28,
          ),
        ),
      ),
    );
  }
}
