import 'package:flutter/material.dart';

import '../../../styles/light/light_colors.dart';
import '../../../widgets/figma_asset.dart';

/// Tarjeta base del flujo: fondo claro, borde verde y radio de 20 px.
class BorderCard extends StatelessWidget {
  const BorderCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LightColors.borderStrong),
      ),
      child: child,
    );
  }
}

/// Píldora usada para "Mejor opción" y el número de vuelo.
class FlightBadge extends StatelessWidget {
  const FlightBadge(this.label, {super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 24,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: LightColors.navIndicator,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: LightColors.primary,
          fontSize: 11,
          fontWeight: FontWeight.w600,
          height: 1.28,
        ),
      ),
    );
  }
}

/// Resumen de vuelo reutilizado en detalle y confirmación.
class FlightSummaryCard extends StatelessWidget {
  const FlightSummaryCard({
    super.key,
    this.date = 'MIÉ, 18 NOV 2026',
    this.flightNumber = 'AE 204',
    this.departure = '10:30',
    this.arrival = '13:45',
    this.originCode = 'MEX',
    this.destinationCode = 'CUN',
    this.originCity = 'Ciudad de México',
    this.destinationCity = 'Cancún',
    this.duration = '2 h 15 min',
    this.footerLeft = 'Turista Flex · 1 adulto',
    this.footerRight = 'Airbus A320',
  });

  final String date;
  final String flightNumber;
  final String departure;
  final String arrival;
  final String originCode;
  final String destinationCode;
  final String originCity;
  final String destinationCity;
  final String duration;
  final String footerLeft;
  final String footerRight;

  @override
  Widget build(BuildContext context) {
    return BorderCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  date,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                    height: 1.28,
                  ),
                ),
              ),
              FlightBadge(flightNumber),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _Endpoint(
                  time: departure,
                  code: originCode,
                  city: originCity,
                ),
              ),
              const SizedBox(width: 8),
              _RouteSummary(duration: duration),
              const SizedBox(width: 8),
              Expanded(
                child: _Endpoint(
                  time: arrival,
                  code: destinationCode,
                  city: destinationCity,
                  alignEnd: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(height: 1, color: LightColors.navBorder),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: Text(
                  footerLeft,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                    height: 1.28,
                  ),
                ),
              ),
              Text(
                footerRight,
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Endpoint extends StatelessWidget {
  const _Endpoint({
    required this.time,
    required this.code,
    required this.city,
    this.alignEnd = false,
  });

  final String time;
  final String code;
  final String city;
  final bool alignEnd;

  @override
  Widget build(BuildContext context) {
    final alignment = alignEnd
        ? CrossAxisAlignment.end
        : CrossAxisAlignment.start;
    final textAlign = alignEnd ? TextAlign.right : TextAlign.left;
    return Column(
      crossAxisAlignment: alignment,
      children: [
        Text(
          time,
          maxLines: 1,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 28,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
        Text(
          code,
          maxLines: 1,
          style: const TextStyle(
            color: LightColors.text,
            fontSize: 15,
            fontWeight: FontWeight.w700,
            height: 1.28,
          ),
        ),
        Text(
          city,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          textAlign: textAlign,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 11,
            height: 1.28,
          ),
        ),
      ],
    );
  }
}

class _RouteSummary extends StatelessWidget {
  const _RouteSummary({required this.duration});

  final String duration;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 74,
      child: Column(
        children: [
          Text(
            duration,
            maxLines: 1,
            style: const TextStyle(
              color: LightColors.muted,
              fontSize: 11,
              height: 1.28,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(width: 20, height: 1, color: LightColors.navBorder),
              const SizedBox(width: 4),
              const FigmaAsset('plane', size: 18),
              const SizedBox(width: 4),
              Container(width: 20, height: 1, color: LightColors.navBorder),
            ],
          ),
          const SizedBox(height: 6),
          const Text(
            'Directo',
            style: TextStyle(
              color: LightColors.primary,
              fontSize: 11,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

class DateOption {
  const DateOption(this.label, this.price, {this.selected = false});

  final String label;
  final String price;
  final bool selected;
}

/// Chips de fechas cercanas con el precio por adulto.
class DateSelector extends StatelessWidget {
  const DateSelector({
    super.key,
    this.options = const [
      DateOption('MAR 17', '\$2,950'),
      DateOption('MIÉ 18', '\$2,850', selected: true),
      DateOption('JUE 19', '\$3,120'),
    ],
    this.onSelect,
  });

  final List<DateOption> options;
  final ValueChanged<int>? onSelect;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var index = 0; index < options.length; index++) ...[
          if (index > 0) const SizedBox(width: 8),
          Expanded(
            child: GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: onSelect == null ? null : () => onSelect!(index),
              child: Container(
                height: 65,
                decoration: BoxDecoration(
                  color: options[index].selected
                      ? LightColors.accent
                      : LightColors.surface,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: LightColors.borderStrong),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      options[index].label,
                      style: TextStyle(
                        color: options[index].selected
                            ? LightColors.text
                            : LightColors.muted,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                        height: 1.28,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      options[index].price,
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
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
    this.originCode = 'MEX',
    this.destinationCode = 'CUN',
    this.originCity = 'Ciudad de México',
    this.destinationCity = 'Cancún',
    this.duration = '2 h 15 min',
    this.recommended = false,
  });

  final String number;
  final String departure;
  final String arrival;
  final String price;
  final VoidCallback onSelect;
  final String originCode;
  final String destinationCode;
  final String originCity;
  final String destinationCity;
  final String duration;
  final bool recommended;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LightColors.borderStrong),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  number,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: LightColors.muted,
                    fontSize: 12,
                    height: 1.28,
                  ),
                ),
              ),
              if (recommended)
                const FlightBadge('Mejor opción')
              else
                const Text(
                  'Turista Flex',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    height: 1.28,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: _Endpoint(
                  time: departure,
                  code: originCode,
                  city: originCity,
                ),
              ),
              const SizedBox(width: 8),
              _RouteSummary(duration: duration),
              const SizedBox(width: 8),
              Expanded(
                child: _Endpoint(
                  time: arrival,
                  code: destinationCode,
                  city: destinationCity,
                  alignEnd: true,
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Divider(height: 1, color: LightColors.navBorder),
          const SizedBox(height: 15),
          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      price,
                      maxLines: 1,
                      style: const TextStyle(
                        color: LightColors.text,
                        fontSize: 23,
                        fontWeight: FontWeight.w700,
                        height: 1.28,
                      ),
                    ),
                    const Text(
                      'MXN · impuestos incluidos',
                      maxLines: 1,
                      style: TextStyle(
                        color: LightColors.muted,
                        fontSize: 11,
                        height: 1.28,
                      ),
                    ),
                  ],
                ),
              ),
              GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTap: onSelect,
                child: Container(
                  width: 66,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: LightColors.accent,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: LightColors.borderStrong),
                  ),
                  child: const Text(
                    'Elegir',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 13,
                      fontWeight: FontWeight.w700,
                      height: 1.28,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// Fila de concepto/precio usada en los resúmenes de pago.
class PriceRow extends StatelessWidget {
  const PriceRow(
    this.label,
    this.value, {
    super.key,
    this.labelSize = 13,
    this.valueSize = 13,
    this.valueWeight = FontWeight.w500,
    this.bold = false,
  });

  final String label;
  final String value;
  final double labelSize;
  final double valueSize;
  final FontWeight valueWeight;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 18),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                color: LightColors.muted,
                fontSize: labelSize,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
                height: 1.28,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: LightColors.text,
              fontSize: valueSize,
              fontWeight: bold ? FontWeight.w700 : valueWeight,
              height: 1.28,
            ),
          ),
        ],
      ),
    );
  }
}

/// Botón principal de las pantallas del flujo.
class PrimaryActionButton extends StatelessWidget {
  const PrimaryActionButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.background = LightColors.accent,
    this.foreground = LightColors.text,
  });

  final String label;
  final VoidCallback onPressed;
  final String? icon;
  final Color background;
  final Color foreground;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(12),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox(
          height: 54,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[
                FigmaAsset(icon!, size: 19, color: foreground),
                const SizedBox(width: 10),
              ],
              Text(
                label,
                style: TextStyle(
                  color: foreground,
                  fontSize: 15,
                  fontWeight: FontWeight.w700,
                  height: 1.28,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
