import 'package:aerolinea/models/ReservacionResumen.dart';
import 'package:aerolinea/services/ReservacionResumenService.dart';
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

String _dinero(double v) {
  final entero = v.truncate().toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
  final dec = v - v.truncate();
  if (dec == 0) return '\$$entero';
  return '\$$entero.${(dec * 100).round().toString().padLeft(2, '0')}';
}

/// Pantalla principal: Pago de tu reserva (Figma node 56:444).
/// Recibe solo el ID de la reservación y carga el resto desde Firestore.
class PaymentScreen extends StatefulWidget {
  const PaymentScreen({super.key, required this.reservacionId});

  final String reservacionId;

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  PaymentMethod _selectedMethod = PaymentMethod.card;
  late Future<ReservacionResumen> _futuro;

  @override
  void initState() {
    super.initState();
    _futuro = ReservacionResumenService().cargar(widget.reservacionId);
  }

  void _recargar() {
    setState(() {
      _futuro = ReservacionResumenService().cargar(widget.reservacionId);
    });
  }

  void _onMethodSelected(PaymentMethod method, ReservacionResumen r) {
    setState(() => _selectedMethod = method);
    final total = _dinero(r.total);

    Widget? destino;
    if (method == PaymentMethod.cash) {
      destino = CashPaymentScreen(reservacionId: r.id);
    } else if (method == PaymentMethod.transfer) {
      destino = BankTransferScreen(reservacionId: r.id);
    } else if (method == PaymentMethod.paypal) {
      destino = PayPalPaymentScreen(reservacionId: r.id);
    }
    if (destino == null) return;


    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => destino!),
    ).then((_) {
      if (mounted) setState(() => _selectedMethod = PaymentMethod.card);
    });
  }

  void _openPolicies() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CancellationPoliciesScreen()),
    );
  }

    void _simulateCardPayment(ReservacionResumen r) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentProcessingScreen(
          reservacionId: r.id,
          methodName: 'Tarjeta de prueba · Visa 4242',
          method: _selectedMethod,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ReservacionResumen>(
      future: _futuro,
      builder: (context, snap) {
        final r = snap.data;
        final cargando = snap.connectionState != ConnectionState.done;

        return FlowScaffold(
          title: 'Pago de tu reserva',
          subtitle: r == null ? '' : '${r.ruta} · ${r.fecha} · ${r.asiento}',
          onBack: () => Navigator.pop(context),
          children: [
            if (cargando)
              const Padding(
                padding: EdgeInsets.all(48),
                child: Center(child: CircularProgressIndicator()),
              )
            else if (snap.hasError || r == null)
              Column(
                children: [
                  const SizedBox(height: 24),
                  const Text(
                    'No se pudo cargar tu reservación.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: LightColors.text, fontSize: 15),
                  ),
                  const SizedBox(height: 16),
                  PrimaryActionButton(
                    label: 'Reintentar',
                    onPressed: _recargar,
                  ),
                ],
              )
            else
              ..._contenido(r),
          ],
        );
      },
    );
  }

  List<Widget> _contenido(ReservacionResumen r) {
    final total = _dinero(r.total);

    return [
      const SimulationNotice(
        badge: 'PAGO DE PRUEBA',
        message: 'No se realizarán cargos reales.',
      ),
      const SizedBox(height: 20),
      const PaymentStagesHeader(currentStage: 1),
      const SizedBox(height: 20),
      PaymentFlightCard(
        route: r.ruta,
        total: '$total MXN',
        details: '${r.fecha} · ${r.vueloNumero} · ${r.pasajero} · '
            'Asiento ${r.asiento}',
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
        onSelect: (m) => _onMethodSelected(m, r),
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
      DemoInputField(
        label: 'Nombre del titular',
        value: r.pasajero.toUpperCase(),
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
        baseFare: _dinero(r.base),
        taxes: r.impuestos > 0 ? _dinero(r.impuestos) : 'Incluidos',
        total: '$total MXN',
      ),
      const SizedBox(height: 20),
      CancellationPolicyLink(onTap: _openPolicies),
      const SizedBox(height: 20),
      PrimaryActionButton(
        label: 'Simular pago · $total',
        onPressed: () => _simulateCardPayment(r),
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
    ];
  }
}