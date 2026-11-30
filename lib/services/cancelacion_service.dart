import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/cancelacion_resumen.dart';
import '../models/reservacion.dart';
import '../models/vuelo.dart';
import 'reservacion_service.dart';
import 'vuelo_service.dart';

const _meses = [
  'ene',
  'feb',
  'mar',
  'abr',
  'may',
  'jun',
  'jul',
  'ago',
  'sep',
  'oct',
  'nov',
  'dic',
];

/// Servicio de negocio para la cancelación y el reembolso de una reservación.
///
/// El reembolso se guarda dentro del documento de la reservación, en el mapa
/// `cancelacion`. No existe una colección aparte.
class CancelacionService {
  final ReservacionService _reservaciones;
  final VueloService _vuelos;

  CancelacionService({
    ReservacionService? reservaciones,
    VueloService? vuelos,
  }) : _reservaciones = reservaciones ?? ReservacionService(),
       _vuelos = vuelos ?? VueloService();

  /// Calcula el resumen de cancelación sin escribir nada.
  ///
  /// Si la reservación ya está cancelada, devuelve los datos guardados.
  Future<CancelacionResumen> calcular(String idReservacion) async {
    if (idReservacion.isEmpty) {
      throw ArgumentError('La reservación es obligatoria.');
    }
    final reserva = await _reservaciones.obtenerReservacionPorId(idReservacion);
    if (reserva == null) {
      throw StateError('No se encontró la reservación.');
    }
    Vuelo? vuelo;
    if (reserva.idVuelo.isNotEmpty) {
      vuelo = await _vuelos.obtenerVueloPorId(reserva.idVuelo);
    }
    return _armar(reserva, vuelo);
  }

  /// Cancela la reservación y devuelve el resumen definitivo con comprobante.
  Future<CancelacionResumen> cancelar({
    required String idReservacion,
    String motivo = 'Cancelación solicitada por el cliente',
  }) async {
    final resumen = await calcular(idReservacion);
    if (resumen.cancelada) {
      throw StateError('La reservación ya está cancelada.');
    }
    final salida = resumen.salida;
    if (salida != null && salida.isBefore(DateTime.now())) {
      throw StateError('No se puede cancelar un vuelo que ya salió.');
    }

    final comprobante = _nuevoComprobante();
    await _reservaciones.cancelarReservacion(
      id: idReservacion,
      motivo: motivo,
      importePagado: resumen.importePagado,
      penalizacion: resumen.penalizacion,
      montoReembolso: resumen.montoReembolso,
      metodoReembolso: resumen.metodoPago,
      comprobante: comprobante,
    );

    return resumen.copyWith(
      comprobante: comprobante,
      fechaCancelacion: DateTime.now(),
      cancelada: true,
    );
  }

  CancelacionResumen _armar(Reservacion reserva, Vuelo? vuelo) {
    final origen = vuelo?.origen ?? const <String, dynamic>{};
    final destino = vuelo?.destino ?? const <String, dynamic>{};
    final origenCodigo = (origen['codigo'] ?? '').toString();
    final destinoCodigo = (destino['codigo'] ?? '').toString();
    final origenCiudad = (origen['ciudad'] ?? '').toString();
    final destinoCiudad = (destino['ciudad'] ?? '').toString();

    final salida = vuelo?.fechaSalida;
    final llegada = vuelo?.fechaLlegada;
    final horaSalida = _hhmm(salida);
    final horaLlegada = _hhmm(llegada);
    final duracion = vuelo?.duracionMin ??
        (salida != null && llegada != null
            ? llegada.difference(salida).inMinutes
            : 0);

    final cancelacion = reserva.cancelacion;
    final cancelada =
        cancelacion.isNotEmpty ||
        reserva.estado.toLowerCase().contains('cancel');
    final importe = reserva.totalPagado;
    final metodo = reserva.metodoPago.isEmpty
        ? 'Método de pago original'
        : reserva.metodoPago;

    final penalizacion = cancelada
        ? _num(cancelacion['penalizacion']) ?? 0
        : _redondear(importe * _tasaPenalizacion(reserva.tarifaSeleccionada));
    final reembolso = cancelada
        ? _num(cancelacion['monto_reembolso']) ?? importe
        : _redondear(importe - penalizacion);

    return CancelacionResumen(
      idReservacion: reserva.idReservacion,
      codigo: reserva.codigoReserva,
      destino: destinoCiudad.isNotEmpty ? destinoCiudad : destinoCodigo,
      numeroVuelo: vuelo?.numeroVuelo ?? '',
      fecha: _fecha(salida),
      itinerario: _itinerario(
        origenCodigo,
        horaSalida,
        destinoCodigo,
        horaLlegada,
      ),
      pasajero: reserva.pasajeroNombre,
      tarifa: reserva.tarifaSeleccionada,
      importePagado:
          cancelada ? _num(cancelacion['importe_pagado']) ?? importe : importe,
      penalizacion: penalizacion,
      montoReembolso: reembolso,
      metodoPago: cancelada
          ? (cancelacion['metodo_reembolso'] ?? metodo).toString()
          : metodo,
      origenCodigo: origenCodigo,
      origenCiudad: origenCiudad,
      destinoCodigo: destinoCodigo,
      destinoCiudad: destinoCiudad,
      horaSalida: horaSalida,
      horaLlegada: horaLlegada,
      duracionMin: duracion,
      salida: salida,
      comprobante: cancelada
          ? (cancelacion['comprobante'] ?? '').toString()
          : '',
      fechaCancelacion: cancelada ? _fechaValor(cancelacion['fecha']) : null,
      cancelada: cancelada,
    );
  }

  /// Porcentaje de penalización según la tarifa contratada.
  ///
  /// Flex permite cancelar sin cargo (igual que la política mostrada en la
  /// app). Plus/Clásica retienen 20% y Básica/Light retienen 50%.
  double _tasaPenalizacion(String tarifa) {
    final t = tarifa.toLowerCase();
    if (t.contains('flex')) return 0;
    if (t.contains('plus') ||
        t.contains('clasica') ||
        t.contains('clásica') ||
        t.contains('premium')) {
      return 0.20;
    }
    if (t.contains('basica') ||
        t.contains('básica') ||
        t.contains('light') ||
        t.contains('economica') ||
        t.contains('económica')) {
      return 0.50;
    }
    return 0.20;
  }

  double _redondear(double valor) => double.parse(valor.toStringAsFixed(2));

  String _nuevoComprobante() {
    final folio = DateTime.now().millisecondsSinceEpoch % 100000;
    return 'C-${folio.toString().padLeft(5, '0')}';
  }

  String _fecha(DateTime? d) =>
      d == null ? '' : '${d.day} ${_meses[d.month - 1]} ${d.year}';

  String _hhmm(DateTime? d) => d == null
      ? ''
      : '${d.hour.toString().padLeft(2, '0')}:'
            '${d.minute.toString().padLeft(2, '0')}';

  String _itinerario(
    String origenCodigo,
    String horaSalida,
    String destinoCodigo,
    String horaLlegada,
  ) {
    final partes = [
      [origenCodigo, horaSalida].where((s) => s.isNotEmpty).join(' '),
      [destinoCodigo, horaLlegada].where((s) => s.isNotEmpty).join(' '),
    ].where((s) => s.isNotEmpty).toList();
    return partes.length == 2 ? '${partes[0]} → ${partes[1]}' : '';
  }

  double? _num(dynamic valor) {
    if (valor is num) return valor.toDouble();
    if (valor is String) return double.tryParse(valor);
    return null;
  }

  DateTime? _fechaValor(dynamic valor) {
    if (valor is Timestamp) return valor.toDate();
    if (valor is DateTime) return valor;
    if (valor is String) return DateTime.tryParse(valor);
    return null;
  }
}
