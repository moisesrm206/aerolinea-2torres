import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/reservacion.dart';
import 'i_reservacion_dao.dart';

/// Implementación de [IReservacionDao] usando Firebase Firestore.
class ReservacionDaoImpl implements IReservacionDao {
  final CollectionReference<Map<String, dynamic>> _coleccion = FirebaseFirestore
      .instance
      .collection('RESERVACIONES'); // Cambiado de 'reservaciones' a 'RESERVACIONES' para mantener consistencia con otras colecciones

  @override
  Future<String> insertar(Reservacion reservacion) async {
    final ref = reservacion.idReservacion.isEmpty
        ? _coleccion.doc()
        : _coleccion.doc(reservacion.idReservacion);
    final data = reservacion.toMap();
    data['id_reservacion'] = ref.id;
    if (reservacion.codigoReserva.isEmpty) {
      data['codigo_reserva'] = ref.id.substring(0, 8).toUpperCase();
    }
    await ref.set(data);
    return ref.id;
  }

  @override
  Future<String> crearPendienteConAsientos(
    Reservacion reservacion,
    List<String> asientos,
  ) async {
    final firestore = FirebaseFirestore.instance;
    final reservaRef = _coleccion.doc();
    final vueloRef = firestore.collection('VUELOS').doc(reservacion.idVuelo);
    final asientosSolicitados = asientos
        .map((seat) => seat.trim().toUpperCase())
        .toList(growable: false);
    if (asientosSolicitados.isEmpty ||
        asientosSolicitados.any(
          (seat) => !RegExp(r'^\d{2}[A-F]$').hasMatch(seat),
        ) ||
        asientosSolicitados.toSet().length != asientosSolicitados.length) {
      throw ArgumentError('La selección de asientos no es válida.');
    }

    await firestore.runTransaction((transaction) async {
      final vueloSnapshot = await transaction.get(vueloRef);
      if (!vueloSnapshot.exists) {
        throw StateError('No se encontró el vuelo seleccionado.');
      }

      final capacidad = await _capacidadAeronave(
        transaction,
        vueloSnapshot.data()!,
      );
      if (!_asientosDentroCapacidad(asientosSolicitados, capacidad)) {
        throw StateError('Uno o más asientos superan la capacidad del avión.');
      }

      final ocupados =
          (vueloSnapshot.data()?['asientos_ocupados'] as List? ?? [])
              .map((seat) => seat.toString().trim().toUpperCase())
              .where((seat) => seat.isNotEmpty)
              .toSet();
      if (asientosSolicitados.any(ocupados.contains)) {
        throw StateError(
          'Uno o más asientos ya fueron ocupados. Vuelve a seleccionar.',
        );
      }

      final data = reservacion.toMap()
        ..['id_reservacion'] = reservaRef.id
        ..['codigo_reserva'] = reservaRef.id.substring(0, 8).toUpperCase()
        ..['estado'] = 'pendiente';
      transaction.update(vueloRef, {
        'asientos_ocupados': [...ocupados, ...asientosSolicitados],
      });
      transaction.set(reservaRef, data);
    });

    return reservaRef.id;
  }

  @override
  Future<void> rechazarYLiberarAsientos(String id) async {
    final firestore = FirebaseFirestore.instance;
    final reservaRef = _coleccion.doc(id);

    await firestore.runTransaction((transaction) async {
      final reservaSnapshot = await transaction.get(reservaRef);
      if (!reservaSnapshot.exists) {
        throw StateError('No se encontró la reservación indicada.');
      }
      final reserva = reservaSnapshot.data()!;
      final estado = reserva['estado']?.toString() ?? '';
      if (estado == 'rechazada') return;
      if (estado == 'confirmada') {
        throw StateError('No se puede rechazar una reservación confirmada.');
      }

      final vueloId = reserva['id_vuelo']?.toString() ?? '';
      if (vueloId.isEmpty) {
        throw StateError('La reservación no tiene un vuelo asociado.');
      }
      final vueloRef = firestore.collection('VUELOS').doc(vueloId);
      final vueloSnapshot = await transaction.get(vueloRef);
      if (!vueloSnapshot.exists) {
        throw StateError('No se encontró el vuelo de la reservación.');
      }

      final asientosReservados = _asientosReservados(reserva);

      final ocupados =
          (vueloSnapshot.data()?['asientos_ocupados'] as List? ?? [])
              .map((seat) => seat.toString().trim().toUpperCase())
              .where((seat) => seat.isNotEmpty)
              .where((seat) => !asientosReservados.contains(seat))
              .toList(growable: false);
      transaction.update(vueloRef, {'asientos_ocupados': ocupados});
      transaction.update(reservaRef, {'estado': 'rechazada'});
    });
  }

  @override
  Future<void> marcarCheckIn({
    required String id,
    required String idPase,
  }) async {
    final firestore = FirebaseFirestore.instance;
    final reservaRef = _coleccion.doc(id);

    await firestore.runTransaction((transaction) async {
      final snapshot = await transaction.get(reservaRef);
      if (!snapshot.exists) {
        throw StateError('No se encontró la reservación del check-in.');
      }
      final estado = snapshot.data()?['estado']?.toString().toLowerCase() ?? '';
      if (estado.contains('cancel') || estado == 'rechazada') {
        throw StateError(
          'No se puede hacer check-in de una reservación cancelada.',
        );
      }

      transaction.update(reservaRef, {
        'check_in': {
          'realizado': true,
          'id_pase': idPase,
          'fecha': FieldValue.serverTimestamp(),
        },
      });
    });
  }

  @override
  Future<void> cancelar({
    required String id,
    required String motivo,
    required double importePagado,
    required double penalizacion,
    required double montoReembolso,
    required String metodoReembolso,
    required String comprobante,
  }) async {
    final firestore = FirebaseFirestore.instance;
    final reservaRef = _coleccion.doc(id);

    await firestore.runTransaction((transaction) async {
      final reservaSnapshot = await transaction.get(reservaRef);
      if (!reservaSnapshot.exists) {
        throw StateError('No se encontró la reservación a cancelar.');
      }
      final reserva = reservaSnapshot.data()!;
      final estado = reserva['estado']?.toString().toLowerCase() ?? '';
      if (estado.contains('cancel')) {
        throw StateError('La reservación ya está cancelada.');
      }

      final vueloId = reserva['id_vuelo']?.toString() ?? '';
      if (vueloId.isEmpty) {
        throw StateError('La reservación no tiene un vuelo asociado.');
      }
      final vueloRef = firestore.collection('VUELOS').doc(vueloId);
      final vueloSnapshot = await transaction.get(vueloRef);
      if (!vueloSnapshot.exists) {
        throw StateError('No se encontró el vuelo de la reservación.');
      }
      final salida = _fechaVuelo(vueloSnapshot.data()?['fecha_salida']);
      if (salida != null && salida.isBefore(DateTime.now())) {
        throw StateError('No se puede cancelar un vuelo que ya salió.');
      }

      final asientosReservados = _asientosReservados(reserva);
      final ocupados =
          (vueloSnapshot.data()?['asientos_ocupados'] as List? ?? [])
              .map((seat) => seat.toString().trim().toUpperCase())
              .where((seat) => seat.isNotEmpty)
              .where((seat) => !asientosReservados.contains(seat))
              .toList(growable: false);
      transaction.update(vueloRef, {'asientos_ocupados': ocupados});

      // Invalida el pase de abordar si ya se había hecho check-in.
      final checkIn = reserva['check_in'];
      if (checkIn is Map && checkIn['id_pase'] != null) {
        final idPase = checkIn['id_pase'].toString();
        if (idPase.isNotEmpty) {
          transaction.delete(firestore.collection('PASES_ABORDAR').doc(idPase));
        }
      }

      transaction.update(reservaRef, {
        'estado': 'cancelada',
        'check_in': FieldValue.delete(),
        'cancelacion': {
          'fecha': FieldValue.serverTimestamp(),
          'motivo': motivo,
          'importe_pagado': importePagado,
          'penalizacion': penalizacion,
          'monto_reembolso': montoReembolso,
          'metodo_reembolso': metodoReembolso,
          'comprobante': comprobante,
          'estado': 'procesada',
        },
      });
    });
  }

  @override
  Future<void> guardarFactura({
    required String id,
    required Map<String, dynamic> factura,
  }) async {
    final firestore = FirebaseFirestore.instance;
    final reservaRef = _coleccion.doc(id);

    await firestore.runTransaction((transaction) async {
      final reservaSnapshot = await transaction.get(reservaRef);
      if (!reservaSnapshot.exists) {
        throw StateError('No se encontró la reservación para facturar.');
      }
      final estado = reservaSnapshot.data()?['estado']?.toString() ?? '';
      if (!estado.contains('confirm')) {
        throw StateError('Solo se puede facturar una reservación confirmada.');
      }

      transaction.update(reservaRef, {'factura': factura});
    });
  }

  @override
  Future<Map<String, dynamic>?> obtenerFactura(String id) async {
    final firestore = FirebaseFirestore.instance;
    final reservaSnapshot = await firestore
        .collection('RESERVACIONES')
        .doc(id)
        .get();
    if (!reservaSnapshot.exists) return null;
    final data = reservaSnapshot.data();
    if (data == null) return null;
    final factura = data['factura'];
    if (factura is Map && factura.isNotEmpty) {
      return Map<String, dynamic>.from(factura);
    }
    return null;
  }

  /// Asientos que ocupa una reservación (pasajeros o asiento principal).
  Set<String> _asientosReservados(Map<String, dynamic> reserva) {
    final asientos = <String>{};
    final rawPasajeros = reserva['pasajeros'];
    if (rawPasajeros is List) {
      for (final rawPasajero in rawPasajeros) {
        if (rawPasajero is Map && rawPasajero['asiento'] is String) {
          final asiento = (rawPasajero['asiento'] as String)
              .trim()
              .toUpperCase();
          if (asiento.isNotEmpty) asientos.add(asiento);
        }
      }
    }
    if (asientos.isEmpty) {
      final asiento = reserva['asiento']?.toString().trim().toUpperCase();
      if (asiento != null && asiento.isNotEmpty) asientos.add(asiento);
    }
    return asientos;
  }

  /// Convierte el valor de `fecha_salida` en un [DateTime].
  DateTime? _fechaVuelo(dynamic valor) {
    if (valor is Timestamp) return valor.toDate();
    if (valor is DateTime) return valor;
    if (valor is String) return DateTime.tryParse(valor);
    return null;
  }

  @override
  Future<void> cambiarAsiento({
    required String id,
    required String usuarioId,
    required String asiento,
  }) async {
    final firestore = FirebaseFirestore.instance;
    final reservaRef = _coleccion.doc(id);
    final nuevoAsiento = asiento.trim().toUpperCase();
    if (!RegExp(r'^\d{2}[A-F]$').hasMatch(nuevoAsiento)) {
      throw ArgumentError('El asiento seleccionado no es válido.');
    }

    await firestore.runTransaction((transaction) async {
      final reservaSnapshot = await transaction.get(reservaRef);
      if (!reservaSnapshot.exists) {
        throw StateError('No se encontró la reservación indicada.');
      }
      final reserva = reservaSnapshot.data()!;
      if (reserva['id_usuario'] != usuarioId) {
        throw StateError('La reservación no pertenece al usuario autenticado.');
      }
      if (reserva['estado'] == 'rechazada') {
        throw StateError(
          'No se puede cambiar el asiento de una reserva rechazada.',
        );
      }

      final vueloId = reserva['id_vuelo']?.toString() ?? '';
      if (vueloId.isEmpty) {
        throw StateError('La reservación no tiene un vuelo asociado.');
      }
      final vueloRef = firestore.collection('VUELOS').doc(vueloId);
      final vueloSnapshot = await transaction.get(vueloRef);
      if (!vueloSnapshot.exists) {
        throw StateError('No se encontró el vuelo de la reservación.');
      }
      final capacidad = await _capacidadAeronave(
        transaction,
        vueloSnapshot.data()!,
      );
      if (!_asientosDentroCapacidad([nuevoAsiento], capacidad)) {
        throw StateError(
          'El asiento seleccionado supera la capacidad del avión.',
        );
      }

      final asientosActuales = <String>{};
      final rawPasajeros = reserva['pasajeros'];
      final pasajeros = rawPasajeros is List
          ? rawPasajeros
                .map((item) => Map<String, dynamic>.from(item as Map))
                .toList()
          : <Map<String, dynamic>>[];
      if (pasajeros.isNotEmpty) {
        final asientoActual = pasajeros.first['asiento']?.toString() ?? '';
        if (asientoActual.isNotEmpty) {
          asientosActuales.add(asientoActual.trim().toUpperCase());
        }
      } else {
        final asientoActual = reserva['asiento']?.toString() ?? '';
        if (asientoActual.isNotEmpty) {
          asientosActuales.add(asientoActual.trim().toUpperCase());
        }
      }

      final ocupados =
          (vueloSnapshot.data()?['asientos_ocupados'] as List? ?? [])
              .map((seat) => seat.toString().trim().toUpperCase())
              .where((seat) => seat.isNotEmpty)
              .toSet();
      if (ocupados.contains(nuevoAsiento) &&
          !asientosActuales.contains(nuevoAsiento)) {
        throw StateError('El asiento seleccionado ya no está disponible.');
      }

      final actualizados =
          ocupados.where((seat) => !asientosActuales.contains(seat)).toSet()
            ..add(nuevoAsiento);
      transaction.update(vueloRef, {
        'asientos_ocupados': actualizados.toList(),
      });
      if (pasajeros.isNotEmpty) {
        pasajeros.first['asiento'] = nuevoAsiento;
        transaction.update(reservaRef, {
          'asiento': nuevoAsiento,
          'pasajeros': pasajeros,
        });
      } else {
        transaction.update(reservaRef, {'asiento': nuevoAsiento});
      }
    });
  }

  Future<int> _capacidadAeronave(
    Transaction transaction,
    Map<String, dynamic> vuelo,
  ) async {
    final idAeronave = vuelo['id_aeronave']?.toString() ?? '';
    if (idAeronave.isEmpty) {
      throw StateError('El vuelo no tiene una aeronave asociada.');
    }
    final aeronaveRef = FirebaseFirestore.instance
        .collection('aeronaves')
        .doc(idAeronave);
    final aeronaveSnapshot = await transaction.get(aeronaveRef);
    final capacidad = aeronaveSnapshot.data()?['capacidad_total'];
    if (!aeronaveSnapshot.exists || capacidad is! num || capacidad <= 0) {
      throw StateError('La aeronave no tiene una capacidad válida.');
    }
    return capacidad.toInt();
  }

  bool _asientosDentroCapacidad(List<String> asientos, int capacidad) {
    const letras = ['A', 'B', 'C', 'D', 'E', 'F'];
    for (final asiento in asientos) {
      final match = RegExp(r'^(\d{2})([A-F])$').firstMatch(asiento);
      if (match == null) return false;
      final fila = int.parse(match.group(1)!);
      final columna = letras.indexOf(match.group(2)!);
      final numeroAsiento = (fila - 1) * letras.length + columna + 1;
      if (numeroAsiento > capacidad) return false;
    }
    return true;
  }

  @override
  Future<void> actualizar(String id, Reservacion reservacion) async {
    await _coleccion.doc(id).update(reservacion.toMap());
  }

  @override
  Future<void> eliminar(String id) async {
    await _coleccion.doc(id).delete();
  }

  @override
  Future<Reservacion?> obtenerPorId(String id) async {
    final doc = await _coleccion.doc(id).get();
    if (!doc.exists) return null;
    return Reservacion.fromMap(doc.data()!);
  }

  @override
  Future<List<Reservacion>> obtenerTodos() async {
    final snapshot = await _coleccion.get();
    return snapshot.docs.map((doc) => Reservacion.fromMap(doc.data())).toList();
  }

  @override
  Stream<List<Reservacion>> obtenerTodosStream() {
    return _coleccion.snapshots().map((snapshot) {
      return snapshot.docs
          .map((doc) => Reservacion.fromMap(doc.data()))
          .toList();
    });
  }

  @override
  Future<List<Reservacion>> obtenerPorCampo(String campo, dynamic valor) async {
    final snapshot = await _coleccion.where(campo, isEqualTo: valor).get();
    return snapshot.docs.map((doc) => Reservacion.fromMap(doc.data())).toList();
  }
}
