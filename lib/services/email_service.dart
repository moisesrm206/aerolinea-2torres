import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server.dart';

/// Servicio de envío de correos por SMTP directo (igual que la app de escritorio).
///
/// ⚠️ Para una app académica está bien. En una app de producción las credenciales
/// no deben ir embebidas en el cliente; se usaría una Cloud Function o backend.
class EmailService {
  // Configura aquí el correo emisor y tu Contraseña de Aplicación de Gmail
  static const String _correoEmisor = 'diegorobel42@gmail.com';
  static const String _passwordApp = 'vnyjklpblrylyafp'; // Sin espacios

  /// Envía el correo de confirmación de reservación por SMTP directo.
  ///
  /// Retorna `true` si el correo se envió correctamente.
  Future<bool> enviarConfirmacionReserva({
    required String reservacionId,
    required String correoDestino,
    required String nombrePasajero,
    required String codigoReserva,
    required String vueloNumero,
    required String ruta,
    required String fecha,
    required String asiento,
    required String totalPagado,
  }) async {
    try {
      final smtpServer = gmail(_correoEmisor, _passwordApp);

      final mensaje = Message()
        ..from = Address(_correoEmisor, 'Aerolíneas 2Torres')
        ..recipients.add(correoDestino.trim())
        ..subject =
            'Confirmación de Reservación $codigoReserva · Aerolíneas 2Torres'
        ..html = _construirHtml(
          nombrePasajero: nombrePasajero,
          codigoReserva: codigoReserva,
          vueloNumero: vueloNumero,
          ruta: ruta,
          fecha: fecha,
          asiento: asiento,
          totalPagado: totalPagado,
        );

      final respuesta = await send(mensaje, smtpServer);

      debugPrint('Correo enviado: ${respuesta.toString()}');

      // Marcar correo_enviado en Firestore
      if (reservacionId.isNotEmpty) {
        await _marcarCorreoEnviado(reservacionId);
      }

      return true;
    } on MailerException catch (e) {
      debugPrint('Error SMTP: $e');
      return false;
    } catch (e) {
      debugPrint('Error inesperado enviando correo: $e');
      return false;
    }
  }

  /// Construye el HTML del correo con el mismo formato que la app de escritorio.
  String _construirHtml({
    required String nombrePasajero,
    required String codigoReserva,
    required String vueloNumero,
    required String ruta,
    required String fecha,
    required String asiento,
    required String totalPagado,
  }) {
    return '''
    <div style="font-family: Arial, sans-serif; max-width: 600px; margin: auto; border: 1px solid #d6e2dc; border-radius: 12px; overflow: hidden;">
      <div style="background-color: #143D2B; color: #ffffff; padding: 20px 24px;">
        <h2 style="margin: 0; font-size: 20px;">Aerolíneas 2Torres</h2>
        <p style="margin: 4px 0 0; color: #b7d4c6; font-size: 13px;">Ticket Electrónico y Confirmación de Vuelo</p>
      </div>
      <div style="padding: 24px; color: #1e293b;">
        <p>Hola <strong>$nombrePasajero</strong>,</p>
        <p>Tu reservación ha sido confirmada y registrada en nuestro sistema. Estos son los detalles de tu viaje:</p>
        <div style="background-color: #f0f7f4; border-left: 4px solid #143D2B; padding: 14px 18px; margin: 18px 0;">
          <span style="font-size: 11px; color: #5c7368; text-transform: uppercase;">Código Localizador</span><br>
          <strong style="font-size: 24px; letter-spacing: 2px; color: #143D2B;">$codigoReserva</strong>
          <div style="font-size: 12px; color: #5c7368; margin-top: 4px;">Ticket electrónico: <strong>$codigoReserva</strong></div>
        </div>
        <table style="width: 100%; border-collapse: collapse; font-size: 14px;">
          <tr><td style="padding: 8px 0; color: #5c7368;">Vuelo:</td><td style="padding: 8px 0; font-weight: bold;">$vueloNumero</td></tr>
          <tr><td style="padding: 8px 0; color: #5c7368;">Ruta:</td><td style="padding: 8px 0; font-weight: bold;">$ruta</td></tr>
          <tr><td style="padding: 8px 0; color: #5c7368;">Fecha y horario:</td><td style="padding: 8px 0; font-weight: bold;">$fecha</td></tr>
          <tr><td style="padding: 8px 0; color: #5c7368;">Pasajeros:</td><td style="padding: 8px 0; font-weight: bold;">$nombrePasajero</td></tr>
          <tr><td style="padding: 8px 0; color: #5c7368;">Asiento(s):</td><td style="padding: 8px 0; font-weight: bold;">$asiento</td></tr>
          <tr><td style="padding: 8px 0; color: #5c7368;">Método de pago:</td><td style="padding: 8px 0; font-weight: bold;">Tarjeta de prueba (Pagado)</td></tr>
          <tr><td style="padding: 8px 0; color: #5c7368;">Total pagado:</td><td style="padding: 8px 0; font-weight: bold; color: #143D2B;">$totalPagado MXN</td></tr>
        </table>
        <p style="margin-top: 22px; font-size: 12px; color: #5c7368;">Presenta tu localizador o ticket electrónico en mostrador o al abordar. ¡Buen viaje!</p>
      </div>
    </div>
    ''';
  }

  /// Marca `correo_enviado: true` en la reservación de Firestore.
  Future<void> _marcarCorreoEnviado(String reservacionId) async {
    try {
      await FirebaseFirestore.instance
          .collection('RESERVACIONES')
          .doc(reservacionId)
          .update({'correo_enviado': true});
    } catch (e) {
      debugPrint('No se pudo marcar correo_enviado: $e');
    }
  }
}
