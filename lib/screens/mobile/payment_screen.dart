import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'bank_transfer_screen.dart';
import 'cancellation_policies_screen.dart';
import 'cash_payment_screen.dart';
import 'payment_processing_screen.dart';
import 'paypal_payment_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';
import 'widgets/payment_widgets.dart';

/// Pantalla principal: Pago de tu reserva (Figma node 56:444).
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({
    super.key,
    this.seat = '12A',
    this.passenger = 'Pasajero',
    this.flightNumber = 'AE 204',
    this.route = 'MEX → CUN',
    this.date = '18 nov 2026',
    this.basePrice = '\$2,150',
    this.taxes = '\$700',
    this.totalPrice = '\$2,850',
    this.reservacionId,
    this.bookingCode,
  });

  final String seat;
  final String passenger;
  final String flightNumber;
  final String route;
  final String date;
  final String basePrice;
  final String taxes;
  final String totalPrice;
  final String? reservacionId;
  final String? bookingCode;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod _selectedMethod = PaymentMethod.card;

  void _onMethodSelected(PaymentMethod method) {
    setState(() => _selectedMethod = method);
    if (method == PaymentMethod.cash) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => CashPaymentScreen(
            seat: widget.seat,
            flightNumber: widget.flightNumber,
            route: widget.route,
            date: widget.date,
            totalPrice: widget.totalPrice,
            reservacionId: widget.reservacionId,
            bookingCode: widget.bookingCode ?? 'A7K9Q2',
          ),
        ),
      ).then((_) {
        if (mounted) setState(() => _selectedMethod = PaymentMethod.card);
      });
    } else if (method == PaymentMethod.transfer) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => BankTransferScreen(
            seat: widget.seat,
            flightNumber: widget.flightNumber,
            route: widget.route,
            date: widget.date,
            totalPrice: widget.totalPrice,
            reservacionId: widget.reservacionId,
            bookingCode: widget.bookingCode ?? 'A7K9Q2',
          ),
        ),
      ).then((_) {
        if (mounted) setState(() => _selectedMethod = PaymentMethod.card);
      });
    } else if (method == PaymentMethod.paypal) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => PayPalPaymentScreen(
            seat: widget.seat,
            flightNumber: widget.flightNumber,
            route: widget.route,
            date: widget.date,
            totalPrice: widget.totalPrice,
            reservacionId: widget.reservacionId,
            bookingCode: widget.bookingCode ?? 'A7K9Q2',
          ),
        ),
      ).then((_) {
        if (mounted) setState(() => _selectedMethod = PaymentMethod.card);
      });
    }
  }

  void _openPolicies() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CancellationPoliciesScreen()),
    );
  }

  void _simulateCardPayment() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentProcessingScreen(
          methodName: 'Tarjeta de prueba · Visa 4242',
          seat: widget.seat,
          passenger: widget.passenger,
          flightNumber: widget.flightNumber,
          route: widget.route,
          date: widget.date,
          totalPrice: widget.totalPrice,
          bookingCode: widget.bookingCode ?? 'A7K9Q2',
          reservacionId: widget.reservacionId,
          method: _selectedMethod,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Pago de tu reserva',
      subtitle: '${widget.route} · ${widget.date} · ${widget.seat}',
      onBack: () => Navigator.pop(context),
      children: [
        const SimulationNotice(
          badge: 'PAGO DE PRUEBA',
          message: 'No se realizarán cargos reales.',
        ),
        const SizedBox(height: 20),
        const PaymentStagesHeader(currentStage: 1),
        const SizedBox(height: 20),
        PaymentFlightCard(
          route: widget.route,
          total: '${widget.totalPrice} MXN',
          details:
              '${widget.date} · ${widget.flightNumber} · ${widget.passenger} · '
              'Asiento ${widget.seat}',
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
          selectedMethod: _selectedMethod,
          onSelect: _onMethodSelected,
        ),
        const SizedBox(height: 20),
        const Text(
          'Tarjeta de débito o crédito',
          style: TextStyle(
            color: LightColors.text,
            fontSize: 16,
            fontWeight: FontWeight.w600,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 12),
        const DemoInputField(
          label: 'Nombre del titular',
          value: 'USUARIO DE PRUEBA',
        ),
        const SizedBox(height: 12),
        const DemoInputField(
          label: 'Número de tarjeta',
          value: '••••  ••••  ••••  4242',
        ),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: DemoInputField(label: 'Vencimiento', value: '12/28'),
            ),
            SizedBox(width: 12),
            Expanded(
              child: DemoInputField(label: 'CVV', value: '•••'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        const Text(
          'Tarjeta de prueba · Visa terminación 4242',
          style: TextStyle(
            color: LightColors.muted,
            fontSize: 11,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 20),
        PaymentPriceBreakdown(
          baseFare: widget.basePrice,
          taxes: widget.taxes,
          total: '${widget.totalPrice} MXN',
        ),
        const SizedBox(height: 20),
        CancellationPolicyLink(onTap: _openPolicies),
        const SizedBox(height: 20),
        PrimaryActionButton(
          label: 'Simular pago · ${widget.totalPrice}',
          onPressed: _simulateCardPayment,
        ),
        const SizedBox(height: 12),
        const Text(
          'Usa solo datos de prueba. No se conecta a un banco.',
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
