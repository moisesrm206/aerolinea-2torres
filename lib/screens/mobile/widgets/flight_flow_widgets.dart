import 'package:flutter/material.dart';

import '../../../styles/light/light_colors.dart';

/// Tarjeta con borde usada en las pantallas del flujo de reservación.
class BorderCard extends StatelessWidget {
  const BorderCard({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LightColors.primary),
      ),
      child: child,
    );
  }
}

/// Selector de fechas usado en los resultados de vuelo.
class DateSelector extends StatelessWidget {
  const DateSelector({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final date in const [
          ('MAR 17', '\$2,950'),
          ('MIÉ 18', '\$2,850'),
          ('JUE 19', '\$3,120'),
        ])
          Expanded(
            child: Container(
              height: 64,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: date.$1 == 'MIÉ 18'
                    ? const Color(0xFFF4FAF6)
                    : LightColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: date.$1 == 'MIÉ 18'
                      ? LightColors.primary
                      : LightColors.border,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(date.$1, style: const TextStyle(fontSize: 11)),
                  Text(
                    date.$2,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

/// Tarjeta de resultado de vuelo.
class FlightResultCard extends StatelessWidget {
  const FlightResultCard({
    super.key,
    required this.number,
    required this.departure,
    required this.arrival,
    required this.price,
    required this.onSelect,
    this.recommended = false,
  });

  final String number;
  final String departure;
  final String arrival;
  final String price;
  final VoidCallback onSelect;
  final bool recommended;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: recommended ? const Color(0xFFF4FAF6) : LightColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LightColors.primary),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                number,
                style: const TextStyle(color: LightColors.muted, fontSize: 12),
              ),
              const Spacer(),
              if (recommended)
                const Text(
                  'Mejor opción',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  departure,
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(Icons.flight, size: 18, color: LightColors.primary),
              Expanded(
                child: Text(
                  arrival,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Text(
                    'MXN · impuestos incluidos',
                    style: TextStyle(color: LightColors.muted, fontSize: 11),
                  ),
                ],
              ),
              const Spacer(),
              OutlinedButton(
                onPressed: onSelect,
                style: OutlinedButton.styleFrom(
                  foregroundColor: LightColors.primary,
                  side: const BorderSide(color: LightColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Elegir'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Indicador de pasos del flujo de reservación.
class StepIndicator extends StatelessWidget {
  const StepIndicator({super.key, required this.active});

  final int active;

  @override
  Widget build(BuildContext context) {
    const labels = ['Vuelo', 'Asiento', 'Confirmación'];
    return Row(
      children: [
        for (var index = 0; index < labels.length; index++)
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(bottom: 8),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: index <= active
                        ? LightColors.primary
                        : const Color(0xFFD4E5D9),
                    width: 3,
                  ),
                ),
              ),
              child: Text(
                labels[index],
                style: TextStyle(
                  color: index <= active
                      ? LightColors.primary
                      : LightColors.muted,
                  fontSize: 12,
                  fontWeight: index <= active
                      ? FontWeight.w700
                      : FontWeight.w400,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

/// Fila de concepto/precio usada en los resúmenes de pago.
class PriceRow extends StatelessWidget {
  const PriceRow(this.label, this.value, {super.key, this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: LightColors.muted,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: LightColors.text,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
