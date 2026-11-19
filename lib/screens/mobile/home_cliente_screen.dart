import 'package:aerolinea/controllers/home_cliente_controller.dart';
import 'package:aerolinea/screens/mobile/widgets/mis_vuelos_section.dart';
import 'package:aerolinea/screens/mobile/widgets/quick_actions_grid.dart';
import 'package:aerolinea/screens/mobile/widgets/welcome_section.dart';
import 'package:aerolinea/screens/mobile/reservation_flow_screens.dart';
import 'package:aerolinea/styles/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// Pantalla principal del cliente (home móvil).
/// Usa los estilos centralizados de lib/styles/ y el HomeClienteController.
class HomeClienteScreen extends StatelessWidget {
  const HomeClienteScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeClienteController()..setUsuarioNombre('Carlos'),
      child: const _HomeClienteView(),
    );
  }
}

class _HomeClienteView extends StatelessWidget {
  const _HomeClienteView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Mi Panel'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Buscar vuelos',
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FlightSearchScreen()),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () {},
          ),
          const SizedBox(width: 8),
          CircleAvatar(
            radius: 16,
            backgroundColor: AppColors.primary,
            child: const Text(
              'C',
              style: TextStyle(color: Colors.white, fontSize: 14),
            ),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const WelcomeSection(
                nombre: 'Carlos',
                nivelViajero: 'Oro',
                millas: 12450,
              ),
              const SizedBox(height: 24),
              const QuickActionsGrid(),
              const SizedBox(height: 32),
              const MisVuelosSection(),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (index) {},
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.flight), label: 'Vuelos'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }
}
