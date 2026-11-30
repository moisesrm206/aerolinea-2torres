import '../models/factura.dart';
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

/// Servicio de negocio para la facturación de reservaciones.
///
/// La factura se guarda embebida en el documento de la reservación, en el campo
/// `factura`. No existe una colección aparte de facturas.
class FacturaService {
  final ReservacionService _reservaciones;
  final VueloService _vuelos;

  FacturaService({ReservacionService? reservaciones, VueloService? vuelos})
    : _reservaciones = reservaciones ?? ReservacionService(),
      _vuelos = vuelos ?? VueloService();

  /// Lee la factura embebida en la reservación, si existe.
  Future<Factura?> obtenerFactura(String idReservacion) async {
    final mapa = await _reservaciones.obtenerFactura(idReservacion);
    if (mapa == null || mapa.isEmpty) return null;
    return Factura.fromMap(mapa);
  }

  /// Calcula los datos de la factura sin guardar nada. Útil para la pantalla de
  /// datos fiscales (vista previa antes de emitir).
  Future<Factura> preview(String idReservacion) async {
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
    return _armarPreview(reserva, vuelo);
  }

  /// Emite la factura y la guarda embebida en RESERVACIONES/<id>.factura.
  Future<Factura> emitir({
    required String idReservacion,
    required String receptorNombre,
    required String receptorRfc,
    required String receptorRegimen,
    required String receptorCodigoPostal,
    required String receptorUsoCfdi,
    required String receptorEmail,
  }) async {
    final reserva = await _reservaciones.obtenerReservacionPorId(idReservacion);
    if (reserva == null) {
      throw StateError('No se encontró la reservación.');
    }
    if (reserva.facturaEmitida) {
      throw StateError('La reservación ya tiene una factura emitida.');
    }
    if (!reserva.estado.toLowerCase().contains('confirm')) {
      throw StateError('Solo se puede facturar una reservación confirmada.');
    }

    Vuelo? vuelo;
    if (reserva.idVuelo.isNotEmpty) {
      vuelo = await _vuelos.obtenerVueloPorId(reserva.idVuelo);
    }

    final folio = _nuevoFolio();
    final ahora = DateTime.now();

    final factura = Factura(
      idFactura: folio,
      folio: folio,
      estado: 'emitida',
      total: reserva.totalPagado,
      moneda: 'MXN',
      fechaEmision: ahora,
      reservaCodigo: reserva.codigoReserva,
      reservaVuelo: vuelo?.numeroVuelo ?? '',
      reservaRuta: _rutaVuelo(vuelo),
      reservaFecha: _fechaTxt(_salidaVuelo(vuelo)),
      receptorNombre: receptorNombre,
      receptorRfc: receptorRfc,
      receptorRegimen: receptorRegimen,
      receptorCodigoPostal: receptorCodigoPostal,
      receptorUsoCfdi: receptorUsoCfdi,
      receptorEmail: receptorEmail,
    );

    await _reservaciones.guardarFactura(
      id: idReservacion,
      factura: factura.toMap(),
    );

    return factura;
  }

  Factura _armarPreview(Reservacion reserva, Vuelo? vuelo) {
    final ahora = DateTime.now();
    return Factura(
      idFactura: '',
      folio: '',
      estado: 'pendiente',
      total: reserva.totalPagado,
      moneda: 'MXN',
      fechaEmision: ahora,
      reservaCodigo: reserva.codigoReserva,
      reservaVuelo: vuelo?.numeroVuelo ?? '',
      reservaRuta: _rutaVuelo(vuelo),
      reservaFecha: _fechaTxt(_salidaVuelo(vuelo)),
      receptorNombre: '',
      receptorRfc: '',
      receptorRegimen: '',
      receptorCodigoPostal: '',
      receptorUsoCfdi: '',
      receptorEmail: '',
    );
  }

  String _rutaVuelo(Vuelo? vuelo) {
    if (vuelo == null) return '';
    final ori = (vuelo.origen['codigo'] ?? '').toString();
    final des = (vuelo.destino['codigo'] ?? '').toString();
    if (ori.isNotEmpty && des.isNotEmpty) return '$ori → $des';
    return '';
  }

  DateTime? _salidaVuelo(Vuelo? vuelo) => vuelo?.fechaSalida;

  String _fechaTxt(DateTime? d) =>
      d == null ? '' : '${d.day} ${_meses[d.month - 1]} ${d.year}';

  String _nuevoFolio() {
    final folio = DateTime.now().millisecondsSinceEpoch % 1000000;
    return 'AER-${folio.toString().padLeft(6, '0')}';
  }
}
