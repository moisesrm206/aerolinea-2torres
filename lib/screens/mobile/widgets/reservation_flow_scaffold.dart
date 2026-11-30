import 'package:aerolinea/models/ReservacionResumen.dart';
import 'package:aerolinea/services/ReservacionResumenService.dart';
import 'package:flutter/material.dart';
import '../../../styles/light/light_colors.dart';
import 'flight_flow_widgets.dart';
import 'mobile_scaffold.dart';

String formatoMXN(double v) {
  final entero = v.truncate().toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+(?!\d))'),
        (_) => ',',
      );
  final dec = v - v.truncate();
  if (dec == 0) return '\$$entero';
  return '\$$entero.${(dec * 100).round().toString().padLeft(2, '0')}';
}

/// FlowScaffold que carga primero la reservación y luego dibuja el contenido.
class ReservacionFlowScaffold extends StatefulWidget {
  const ReservacionFlowScaffold({
    super.key,
    required this.reservacionId,
    required this.title,
    required this.subtitle,
    required this.builder,
  });

  final String reservacionId;
  final String title;
  final String Function(ReservacionResumen r) subtitle;
  final List<Widget> Function(BuildContext context, ReservacionResumen r)
      builder;

  @override
  State<ReservacionFlowScaffold> createState() =>
      _ReservacionFlowScaffoldState();
}

class _ReservacionFlowScaffoldState extends State<ReservacionFlowScaffold> {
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

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<ReservacionResumen>(
      future: _futuro,
      builder: (context, snap) {
        final r = snap.data;
        final cargando = snap.connectionState != ConnectionState.done;

        return FlowScaffold(
          title: widget.title,
          subtitle: r == null ? '' : widget.subtitle(r),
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
              ...widget.builder(context, r),
          ],
        );
      },
    );
  }
}