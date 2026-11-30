import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/pago.dart';
import 'i_pago_dao.dart';

/// Implementación de [IPagoDao] usando Firebase Firestore.
class PagoDaoImpl implements IPagoDao {
  final CollectionReference<Map<String, dynamic>> _coleccion = FirebaseFirestore
      .instance
      .collection('PAGOS'); // Cambiado de 'pagos' a 'PAGOS' para mantener consistencia con otras colecciones

  @override
  Future<String> insertar(Pago pago) async {
    final ref = pago.idPago.isEmpty
        ? _coleccion.doc()
        : _coleccion.doc(pago.idPago);
    final data = pago.toMap();
    data['id_pago'] = ref.id;
    await ref.set(data);
    return ref.id;
  }

  @override
  Future<String> confirmarPago(Pago pago) async {
    if (pago.idReservacion.isEmpty || pago.monto <= 0 || !pago.monto.isFinite) {
      throw ArgumentError('Los datos del pago no son válidos.');
    }

    final firestore = FirebaseFirestore.instance;
    final reservaRef = firestore
        .collection('RESERVACIONES')
        .doc(pago.idReservacion);
    final pagoRef = _coleccion.doc();

    await firestore.runTransaction((transaction) async {
      final reservaSnapshot = await transaction.get(reservaRef);
      if (!reservaSnapshot.exists) {
        throw StateError('No se encontró la reservación indicada.');
      }

      final reserva = reservaSnapshot.data()!;
      if (reserva['id_usuario'] != pago.idUsuario) {
        throw StateError('La reservación no pertenece al usuario autenticado.');
      }
      final estado = reserva['estado']?.toString() ?? '';
      if (estado == 'rechazada') {
        throw StateError(
          'La reservación fue rechazada y sus asientos liberados.',
        );
      }
      if (estado == 'confirmada') {
        throw StateError('La reservación ya tiene un pago confirmado.');
      }

      final totalReserva = (reserva['total_reserva'] as num?)?.toDouble();
      if (totalReserva == null || (totalReserva - pago.monto).abs() >= 0.01) {
        throw StateError('El importe no coincide con la reservación.');
      }

      final data = pago.toMap()..['id_pago'] = pagoRef.id;
      transaction.set(pagoRef, data);
      transaction.update(reservaRef, {
        'total_pagado': pago.monto,
        'metodo': pago.metodo,
        'estado': 'confirmada',
      });
    });

    return pagoRef.id;
  }

  @override
  Future<void> actualizar(String id, Pago pago) async {
    await _coleccion.doc(id).update(pago.toMap());
  }

  @override
  Future<void> eliminar(String id) async {
    await _coleccion.doc(id).delete();
  }

  @override
  Future<Pago?> obtenerPorId(String id) async {
    final doc = await _coleccion.doc(id).get();
    if (!doc.exists) return null;
    return Pago.fromMap(doc.data()!);
  }

  @override
  Future<List<Pago>> obtenerTodos() async {
    final snapshot = await _coleccion.get();
    return snapshot.docs.map((doc) => Pago.fromMap(doc.data())).toList();
  }

  @override
  Stream<List<Pago>> obtenerTodosStream() {
    return _coleccion.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Pago.fromMap(doc.data())).toList();
    });
  }

  @override
  Future<List<Pago>> obtenerPorCampo(String campo, dynamic valor) async {
    final snapshot = await _coleccion.where(campo, isEqualTo: valor).get();
    return snapshot.docs.map((doc) => Pago.fromMap(doc.data())).toList();
  }
}
