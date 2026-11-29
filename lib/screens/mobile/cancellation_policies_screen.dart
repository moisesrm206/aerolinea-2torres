import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';
import 'widgets/flight_flow_widgets.dart';
import 'widgets/mobile_scaffold.dart';
import 'widgets/payment_widgets.dart';

/// Pantalla: Cancelación y reembolsos (Figma node 61:24).
class CancellationPoliciesScreen extends StatelessWidget {
  const CancellationPoliciesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FlowScaffold(
      title: 'Cancelación y reembolsos',
      subtitle: 'Condiciones de Turista Flex · Demo',
      onBack: () => Navigator.pop(context),
      children: [
        const SimulationNotice(
          badge: 'POLÍTICAS PROPUESTAS · DEMO',
          message: 'Reglas de ejemplo, sujetas a validación comercial y legal.',
        ),
        const SizedBox(height: 20),
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: const [
              Text(
                'Cancela antes de la salida',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 19,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Aplica a Turista Flex en esta simulación.',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 12,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Cargo por cancelación',
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 14,
                        height: 1.28,
                      ),
                    ),
                  ),
                  Text(
                    '\$0 MXN',
                    style: TextStyle(
                      color: LightColors.primary,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'Reembolso del 100% del importe pagado.',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Otras tarifas pueden tener condiciones distintas.',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 12,
                  height: 1.28,
                ),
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
                '¿Cómo solicito una cancelación?',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 14),
              _PolicyStep(
                title: '01  Abre el detalle de tu reserva',
                desc: 'Mis vuelos → Ver detalle → Cancelar reserva.',
              ),
              SizedBox(height: 10),
              _PolicyStep(
                title: '02  Revisa y confirma',
                desc: 'Comprueba el importe a devolver antes de confirmar.',
              ),
              SizedBox(height: 10),
              Text(
                'Si aún no pagaste, se anula la solicitud; no hay un importe que reembolsar.',
                style: TextStyle(
                  color: LightColors.muted,
                  fontSize: 12,
                  height: 1.28,
                ),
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
                '¿Dónde recibes tu reembolso?',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 14),
              _RefundChannel(
                method: 'Tarjeta',
                info: 'Al mismo medio de pago utilizado.',
              ),
              SizedBox(height: 10),
              _RefundChannel(
                method: 'PayPal',
                info: 'A la cuenta PayPal que realizó el pago.',
              ),
              SizedBox(height: 10),
              _RefundChannel(
                method: 'Transferencia',
                info: 'A la cuenta desde la que se recibió el pago.',
              ),
              SizedBox(height: 10),
              _RefundChannel(
                method: 'Efectivo',
                info: 'Soporte coordina contigo el medio de devolución.',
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
                'Plazo estimado de la demo',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 8),
              Text(
                '5 a 10 días hábiles',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
              SizedBox(height: 6),
              Text(
                'Después de aprobar la solicitud. Consulta el estado en el detalle de tu reserva.',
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
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '¿Tu caso es diferente?',
              style: TextStyle(
                color: LightColors.text,
                fontSize: 15,
                fontWeight: FontWeight.w600,
                height: 1.28,
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Para vuelos iniciados, no presentaciones o cancelaciones de la aerolínea, solicita una revisión con soporte.',
              style: TextStyle(
                color: LightColors.muted,
                fontSize: 12,
                height: 1.28,
              ),
            ),
            const SizedBox(height: 6),
            GestureDetector(
              onTap: () {
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    const SnackBar(content: Text('Soporte Aera: soporte@aerolineas2torres.com')),
                  );
              },
              child: const Text(
                'Contactar soporte',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  height: 1.28,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        PrimaryActionButton(
          label: 'Entendido',
          onPressed: () => Navigator.pop(context),
        ),
      ],
    );
  }
}

class _PolicyStep extends StatelessWidget {
  const _PolicyStep({required this.title, required this.desc});

  final String title;
  final String desc;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 3),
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

class _RefundChannel extends StatelessWidget {
  const _RefundChannel({required this.method, required this.info});

  final String method;
  final String info;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          method,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 14,
            fontWeight: FontWeight.w600,
            height: 1.28,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          info,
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
