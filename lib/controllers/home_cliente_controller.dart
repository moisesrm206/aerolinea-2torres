import 'package:aerolinea/models/aeronave.dart';
import 'package:aerolinea/models/cancelacion_resumen.dart';
import 'package:aerolinea/models/pago.dart';
import 'package:aerolinea/models/pase_abordar.dart';
import 'package:aerolinea/models/pasajero_reservacion.dart';
import 'package:aerolinea/models/reservacion.dart';
import 'package:aerolinea/models/usuario.dart';
import 'package:aerolinea/models/vuelo.dart';
import 'package:aerolinea/services/aeronave_service.dart';
import 'package:aerolinea/services/aera_club_service.dart';
import 'package:aerolinea/services/cancelacion_service.dart';
import 'package:aerolinea/services/pago_service.dart';
import 'package:aerolinea/services/pase_abordar_service.dart';
import 'package:aerolinea/services/reservacion_service.dart';
import 'package:aerolinea/services/vuelo_service.dart';

import 'base_controller.dart';

/// Controlador para la pantalla de inicio del cliente.
/// Expone los métodos que los botones del home del cliente registrarán.
class HomeClienteController extends BaseController {
  final VueloService _vueloService;
  final AeronaveService _aeronaveService;
  final ReservacionService _reservacionService;
  final PagoService _pagoService;
  final PaseAbordarService _paseAbordarService;
  final CancelacionService _cancelacionService;
  final AeraClubService _aeraClubService;

  HomeClienteController({
    VueloService? vueloService,
    AeronaveService? aeronaveService,
    ReservacionService? reservacionService,
    PagoService? pagoService,
    PaseAbordarService? paseAbordarService,
    CancelacionService? cancelacionService,
    AeraClubService? aeraClubService,
  }) : _vueloService = vueloService ?? VueloService(),
       _aeronaveService = aeronaveService ?? AeronaveService(),
       _reservacionService = reservacionService ?? ReservacionService(),
       _pagoService = pagoService ?? PagoService(),
       _paseAbordarService = paseAbordarService ?? PaseAbordarService(),
       _cancelacionService = cancelacionService ?? CancelacionService(),
       _aeraClubService = aeraClubService ?? AeraClubService();

  String? _usuarioNombre;
  String? get usuarioNombre => _usuarioNombre;

  Usuario? _usuario;
  Usuario? get usuario => _usuario;

  String? _usuarioId;
  void setUsuarioId(String id) => _usuarioId = id;

  void setUsuario(Usuario usuario) {
    _usuario = usuario;
    _usuarioId = usuario.uid;
    _usuarioNombre = usuario.nombreCompleto;
    notifyListeners();
  }

  List<Vuelo> _vuelos = [];
  List<Vuelo> get vuelos => _vuelos;

  List<Reservacion> _reservaciones = [];
  List<Reservacion> get reservaciones => _reservaciones;

  Future<Aeronave?> obtenerAeronavePorId(String id) {
    return _aeronaveService.obtenerAeronavePorId(id);
  }

  Future<Vuelo?> obtenerVueloPorId(String id) {
    return _vueloService.obtenerVueloPorId(id);
  }

  Future<void> obtenerVuelos() async {
    setLoading(true);
    try {
      _vuelos = await _vueloService.obtenerTodosLosVuelos();
      setLoading(false);
    } catch (e) {
      setError('Error al cargar vuelos: $e');
    }
  }

  Future<void> obtenerReservaciones() async {
    setLoading(true);
    try {
      _reservaciones = await _reservacionService.obtenerReservacionesPorCampo(
        'id_usuario',
        _usuarioId ?? '',
      );
      setLoading(false);
    } catch (e) {
      setError('Error al cargar reservaciones: $e');
    }
  }

  /// Método base para ver mis reservas.
  void verMisReservas() {
    clearMessages();
  }

  /// Crea la reserva pendiente y ocupa sus asientos en la misma transacción.
  Future<String?> reservarVuelo({
    required Vuelo vuelo,
    required String tarifaSeleccionada,
    required double total,
    required List<PasajeroReservacion> pasajeros,
  }) async {
    final usuarioId = _usuarioId;
    if (usuarioId == null || usuarioId.isEmpty) {
      setError('Inicia sesión para crear una reservación.');
      return null;
    }
    if (vuelo.idVuelo.isEmpty ||
        tarifaSeleccionada.trim().isEmpty ||
        !total.isFinite ||
        total <= 0 ||
        pasajeros.isEmpty) {
      setError(
        'Los datos de la reservación están incompletos o no son válidos.',
      );
      return null;
    }

    final asientos = pasajeros
        .map((pasajero) => pasajero.asiento.trim().toUpperCase())
        .toList(growable: false);
    if (asientos.any((seat) => seat.isEmpty) ||
        asientos.toSet().length != asientos.length) {
      setError('Asigna un asiento distinto a cada pasajero.');
      return null;
    }

    setLoading(true);
    try {
      final reservacion = Reservacion(
        idReservacion: '',
        codigoReserva: '',
        idUsuario: usuarioId,
        idVuelo: vuelo.idVuelo,
        pasajeroNombre: pasajeros.first.nombreCompleto,
        asiento: asientos.first,
        zonaAsiento: '',
        tarifaSeleccionada: tarifaSeleccionada,
        totalPagado: 0,
        totalReserva: total,
        metodoPago: 'Pendiente',
        fechaReserva: DateTime.now(),
        correoEnviado: false,
        cancelacion: {},
        pasajeros: pasajeros,
        estado: 'pendiente',
      );
      final id = await _reservacionService.crearPendienteConAsientos(
        reservacion,
        asientos,
      );
      setSuccess('Reservación pendiente de pago.');
      return id;
    } catch (e) {
      setError('Error al crear la reservación: $e');
      return null;
    }
  }

  /// Registra el pago confirmado de una reservación.
  Future<bool> registrarPago({
    required String idReservacion,
    required String metodo,
    required double monto,
  }) async {
    if (idReservacion.isEmpty || !monto.isFinite || monto <= 0) {
      setError('Los datos para confirmar el pago no son válidos.');
      return false;
    }

    setLoading(true);
    try {
      final reservacion = await _reservacionService.obtenerReservacionPorId(
        idReservacion,
      );
      if (reservacion == null) {
        setError('No se encontró la reservación indicada.');
        return false;
      }
      if (reservacion.idUsuario != _usuarioId || _usuarioId == null) {
        setError('La reservación no pertenece al usuario autenticado.');
        return false;
      }

      final pago = Pago(
        idPago: '',
        idReservacion: idReservacion,
        idUsuario: _usuarioId!,
        metodo: metodo,
        ultimosDigitos: '',
        monto: monto,
        moneda: 'MXN',
        estado: 'aprobado_prueba',
        fechaPago: DateTime.now(),
      );
      await _pagoService.confirmarPago(pago);

      setSuccess('Pago de prueba registrado correctamente.');
      return true;
    } catch (e) {
      setError('Error al registrar el pago: $e');
      return false;
    }
  }

  Future<bool> rechazarPagoDePrueba(String idReservacion) async {
    if (idReservacion.isEmpty) {
      setError('No hay una reservación asociada al pago.');
      return false;
    }
    setLoading(true);
    try {
      await _reservacionService.rechazarYLiberarAsientos(idReservacion);
      setSuccess('Pago de prueba rechazado; los asientos fueron liberados.');
      return true;
    } catch (e) {
      setError('Error al liberar la reservación rechazada: $e');
      return false;
    }
  }

  Future<bool> cambiarAsiento({
    required String idReservacion,
    required String asiento,
  }) async {
    final usuarioId = _usuarioId;
    if (idReservacion.isEmpty || usuarioId == null || usuarioId.isEmpty) {
      setError('No hay una reservación activa para cambiar el asiento.');
      return false;
    }
    setLoading(true);
    try {
      await _reservacionService.cambiarAsiento(
        id: idReservacion,
        usuarioId: usuarioId,
        asiento: asiento,
      );
      setSuccess('El nuevo asiento se guardó correctamente.');
      return true;
    } catch (e) {
      setError('Error al cambiar el asiento: $e');
      return false;
    }
  }

  /// Registra el check-in (crea o reutiliza el pase de abordar asociado).
  ///
  /// Devuelve el [PaseAbordar] generado, o `null` si no se pudo completar.
  Future<PaseAbordar?> hacerCheckIn({
    String? reservacionId,
    String? idVuelo,
    String? pasajeroNombre,
  }) async {
    if (reservacionId == null || reservacionId.isEmpty) {
      setError('No hay una reservación activa para el check-in.');
      return null;
    }
    setLoading(true);
    try {
      final reservacion = await _reservacionService.obtenerReservacionPorId(
        reservacionId,
      );
      if (reservacion == null) {
        setError('Reserva no encontrada para el check-in.');
        return null;
      }
      if (reservacion.estado.toLowerCase().contains('cancel') ||
          reservacion.estado.toLowerCase() == 'rechazada') {
        setError('No se puede hacer check-in de una reservación cancelada.');
        return null;
      }

      final asiento = reservacion.asiento.trim().toUpperCase();
      final grupo = reservacion.zonaAsiento.isNotEmpty
          ? reservacion.zonaAsiento
          : _grupoPorAsiento(asiento);

      final pase = await _paseAbordarService.crearParaReservacion(
        idReservacion: reservacionId,
        grupoAbordaje: grupo,
        codigoReserva: reservacion.codigoReserva,
        asiento: asiento,
      );
      await _reservacionService.marcarCheckIn(
        id: reservacionId,
        idPase: pase.idPase,
      );

      setSuccess('Check-in realizado correctamente');
      return pase;
    } catch (e) {
      setError('Error al realizar check-in: $e');
      return null;
    }
  }

  /// Grupo de abordaje sugerido a partir de la fila del asiento.
  String _grupoPorAsiento(String asiento) {
    final fila = int.tryParse(asiento.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0;
    if (fila == 0) return '';
    if (fila <= 10) return 'Grupo 1';
    if (fila <= 20) return 'Grupo 2';
    return 'Grupo 3';
  }

  /// Cancela una reservación y devuelve el resumen del reembolso.
  Future<CancelacionResumen?> cancelarReservacion({
    required String idReservacion,
    String motivo = 'Cancelación solicitada por el cliente',
  }) async {
    if (idReservacion.isEmpty) {
      setError('No hay una reservación para cancelar.');
      return null;
    }
    setLoading(true);
    try {
      final resumen = await _cancelacionService.cancelar(
        idReservacion: idReservacion,
        motivo: motivo,
      );
      setSuccess('Reservación cancelada correctamente.');
      return resumen;
    } catch (e) {
      setError('No se pudo cancelar la reservación: $e');
      return null;
    }
  }

  /// Inscribe al usuario autenticado en Aera Club.
  Future<bool> inscribirAeraClub({
    required String nombre,
    required String email,
    required String asientoPreferido,
    required String preferenciaAlimentos,
  }) async {
    final uid = _usuarioId;
    if (uid == null || uid.isEmpty) {
      setError('Inicia sesión para inscribirte en Aera Club.');
      return false;
    }
    setLoading(true);
    try {
      await _aeraClubService.inscribir(
        uid: uid,
        nombre: nombre,
        email: email,
        asientoPreferido: asientoPreferido,
        preferenciaAlimentos: preferenciaAlimentos,
      );
      setSuccess('¡Te has inscrito en Aera Club!');
      return true;
    } catch (e) {
      setError('No se pudo completar la inscripción: $e');
      return false;
    } finally {
      setLoading(false);
    }
  }

  /// Método base para ver el pase de abordar.
  void verPaseAbordar() {
    clearMessages();
  }

  /// Establece el nombre del usuario logueado.
  void setUsuarioNombre(String nombre) {
    _usuarioNombre = nombre;
    notifyListeners();
  }

  /// Cierra la sesión del usuario (limpia el estado local).
  Future<void> cerrarSesion() async {
    _usuario = null;
    _usuarioId = null;
    _usuarioNombre = null;
    notifyListeners();
  }
}
