import 'package:aerolinea/models/ReservacionResumen.dart';
import 'package:aerolinea/screens/mobile/widgets/reservation_flow_scaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../styles/light/light_colors.dart';
import 'cancellation_policies_screen.dart';
import 'payment_processing_screen.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/payment_widgets.dart';


/// Pantalla: Transferencia bancaria (Figma node 56:488).
class BankTransferScreen extends StatelessWidget {
  const BankTransferScreen({super.key, required this.reservacionId});

  final String reservacionId;

  static const _bank = 'Banco de prueba';
  static const _beneficiary = 'Aera · Entorno demo';

  String _clabe(ReservacionResumen r) => 'DEMO-AERA-${r.codigo}';

  void _copyBankData(BuildContext context, ReservacionResumen r) {
    Clipboard.setData(ClipboardData(
      text: 'CLABE: ${_clabe(r)}\nBanco: $_bank\n'
          'Beneficiario: $_beneficiary\nConcepto: ${r.codigo}\n'
          'Importe: ${formatoMXN(r.total)} MXN',
    ));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        const SnackBar(
            content: Text('Datos bancarios copiados al portapapeles.')),
      );
  }

  void _openPolicies(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const CancellationPoliciesScreen()),
    );
  }

  void _simulateTransfer(BuildContext context, ReservacionResumen r) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PaymentProcessingScreen(
          reservacionId: r.id,
          methodName: 'Transferencia · SPEI demo',
          method: PaymentMethod.transfer,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ReservacionFlowScaffold(
      reservacionId: reservacionId,
      title: 'Transferencia bancaria',
      subtitle: (_) => 'Datos bancarios de demostración',
      builder: (context, r) {
        final total = formatoMXN(r.total);
        return [
          const SimulationNotice(
            badge: 'TRANSFERENCIA · SIMULACIÓN',
            message:
                'No transfieras dinero. Estos datos no son bancarios reales.',
          ),
          const SizedBox(height: 20),
          const WarningNotice(
            title: 'Esperando tu transferencia',
            description:
                'La reserva sigue pendiente hasta que el pago sea aprobado.',
          ),
          const SizedBox(height: 20),
          BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  'CUENTA DE DEMOSTRACIÓN',
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w500,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  _clabe(r),
                  style: const TextStyle(
                    color: LightColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 14),
                PriceRow('Banco', _bank,
                    labelSize: 14,
                    valueSize: 14,
                    valueWeight: FontWeight.w600),
                const SizedBox(height: 10),
                PriceRow('Beneficiario', _beneficiary,
                    labelSize: 14,
                    valueSize: 14,
                    valueWeight: FontWeight.w600),
                const SizedBox(height: 10),
                PriceRow('Concepto', r.codigo,
                    labelSize: 14,
                    valueSize: 14,
                    valueWeight: FontWeight.w600),
                const SizedBox(height: 10),
                PriceRow('Importe exacto', '$total MXN',
                    labelSize: 18, valueSize: 18, bold: true),
                const SizedBox(height: 16),
                PrimaryActionButton(
                  label: 'Copiar datos de prueba',
                  background: LightColors.navIndicator,
                  foreground: LightColors.primary,
                  icon: 'copy',
                  onPressed: () => _copyBankData(context, r),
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
                  'Antes de continuar',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '01  Usa el concepto ${r.codigo} para identificar tu reserva.',
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 14,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '02  El importe de esta operación es de $total MXN.',
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 14,
                    height: 1.28,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  '03  En esta demo, el siguiente botón simula la recepción del pago.',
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
          PrimaryActionButton(
            label: 'Simular transferencia',
            onPressed: () => _simulateTransfer(context, r),
          ),
          const SizedBox(height: 10),
          PrimaryActionButton(
            label: 'Elegir otro método',
            background: LightColors.navIndicator,
            foreground: LightColors.primary,
            onPressed: () => Navigator.pop(context),
          ),
          const SizedBox(height: 12),
          Text(
            '${r.ruta} · ${r.fecha} · Asiento ${r.asiento}',
            textAlign: TextAlign.center,
            style: const TextStyle(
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