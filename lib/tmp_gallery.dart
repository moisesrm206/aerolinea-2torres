import 'package:aerolinea/screens/mobile/aera_club_screen.dart';
import 'package:aerolinea/screens/mobile/bank_transfer_screen.dart';
import 'package:aerolinea/screens/mobile/cancellation_policies_screen.dart';
import 'package:aerolinea/screens/mobile/cash_payment_screen.dart';
import 'package:aerolinea/screens/mobile/check_in_completado_screen.dart';
import 'package:aerolinea/screens/mobile/check_in_screen.dart';
import 'package:aerolinea/screens/mobile/confirmar_cancelacion_screen.dart';
import 'package:aerolinea/screens/mobile/datos_fiscales_screen.dart';
import 'package:aerolinea/screens/mobile/detalle_reserva_cancelada_screen.dart';
import 'package:aerolinea/screens/mobile/estadisticas_personales_screen.dart';
import 'package:aerolinea/screens/mobile/factura_emitida_screen.dart';
import 'package:aerolinea/screens/mobile/facturacion_screen.dart';
import 'package:aerolinea/screens/mobile/flight_detail_screen.dart';
import 'package:aerolinea/screens/mobile/flight_results_screen.dart';
import 'package:aerolinea/screens/mobile/home_cliente_screen.dart';
import 'package:aerolinea/screens/mobile/inscripcion_aera_club_screen.dart';
import 'package:aerolinea/screens/mobile/mi_perfil_screen.dart';
import 'package:aerolinea/screens/mobile/mis_vuelos_screen.dart';
import 'package:aerolinea/screens/mobile/pase_de_abordar_screen.dart';
import 'package:aerolinea/screens/mobile/payment_declined_screen.dart';
import 'package:aerolinea/screens/mobile/payment_processing_screen.dart';
import 'package:aerolinea/screens/mobile/payment_screen.dart';
import 'package:aerolinea/screens/mobile/paypal_payment_screen.dart';
import 'package:aerolinea/screens/mobile/reservation_confirmed_screen.dart';
import 'package:aerolinea/screens/mobile/seat_selection_screen.dart';
import 'package:aerolinea/styles/app_theme.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: appTheme,
      home: Scaffold(
        backgroundColor: const Color(0xFF6B7280),
        body: Center(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                _Frame(title: 'Inicio (Home)', child: HomeClienteScreen()),
                _Frame(title: 'Resultados', child: FlightResultsScreen()),
                _Frame(title: 'Detalle', child: FlightDetailScreen()),
                _Frame(title: 'Asientos', child: SeatSelectionScreen()),
                _Frame(title: 'Pago (56:444)', child: PaymentScreen()),
                _Frame(title: 'Efectivo (56:466)', child: CashPaymentScreen()),
                _Frame(title: 'Transferencia (56:488)', child: BankTransferScreen()),
                _Frame(title: 'PayPal (61:2)', child: PayPalPaymentScreen()),
                _Frame(title: 'Procesando (56:510)', child: PaymentProcessingScreen()),
                _Frame(title: 'Confirmada', child: ReservationConfirmedScreen()),
                _Frame(title: 'Rechazado (72:26)', child: PaymentDeclinedScreen()),
                _Frame(title: 'Políticas (61:24)', child: CancellationPoliciesScreen()),
                _Frame(title: 'Mis vuelos (4:11411)', child: MisVuelosScreen()),
                _Frame(title: 'Check-in (72:18)', child: CheckInScreen()),
                _Frame(title: 'Check-in Hecho (72:22)', child: CheckInCompletadoScreen()),
                _Frame(title: 'Pase de abordar (4:11603)', child: PaseDeAbordarScreen()),
                _Frame(title: 'Cancelar viaje (72:14)', child: ConfirmarCancelacionScreen()),
                _Frame(title: 'Reserva cancelada (4:11510)', child: DetalleReservaCanceladaScreen()),
                _Frame(title: 'Actividad (4:11683)', child: EstadisticasPersonalesScreen()),
                _Frame(title: 'Perfil (72:2)', child: MiPerfilScreen()),
                _Frame(title: 'Aera Club (72:6)', child: AeraClubScreen()),
                _Frame(title: 'Inscripción Club (72:10)', child: InscripcionAeraClubScreen()),
                _Frame(title: 'Facturación (56:2)', child: FacturacionScreen()),
                _Frame(title: 'Datos fiscales (56:24)', child: DatosFiscalesScreen()),
                _Frame(title: 'Factura emitida (56:46)', child: FacturaEmitidaScreen()),
              ],
            ),
          ),
        ),
      ),
    ),
  );
}

class _Frame extends StatelessWidget {
  const _Frame({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.black54,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 8),
          ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: SizedBox(width: 412, height: 915, child: child),
          ),
        ],
      ),
    );
  }
}
