import 'package:flutter/material.dart';

import '../../styles/light/light_colors.dart';

class FlightSearchScreen extends StatefulWidget {
  const FlightSearchScreen({super.key});

  @override
  State<FlightSearchScreen> createState() => _FlightSearchScreenState();
}

class _FlightSearchScreenState extends State<FlightSearchScreen> {
  bool _oneWay = true;

  @override
  Widget build(BuildContext context) {
    return _MobileScaffold(
      title: null,
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const Text(
            'Hola, Valeria',
            style: TextStyle(color: LightColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 3),
          const Text(
            '¿A dónde volamos?',
            style: TextStyle(
              color: LightColors.text,
              fontSize: 28,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          _BorderCard(
            child: Column(
              children: [
                SegmentedButton<bool>(
                  segments: const [
                    ButtonSegment(value: true, label: Text('Solo ida')),
                    ButtonSegment(value: false, label: Text('Ida y vuelta')),
                  ],
                  selected: {_oneWay},
                  onSelectionChanged: (value) =>
                      setState(() => _oneWay = value.first),
                  style: ButtonStyle(
                    backgroundColor: WidgetStateProperty.resolveWith(
                      (states) => states.contains(WidgetState.selected)
                          ? LightColors.accent
                          : LightColors.surface,
                    ),
                    foregroundColor: const WidgetStatePropertyAll(
                      LightColors.text,
                    ),
                    side: WidgetStatePropertyAll(
                      BorderSide(color: LightColors.border),
                    ),
                    shape: const WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _SearchField(
                  label: 'Origen',
                  icon: Icons.flight_takeoff,
                  value: 'Ciudad de México · MEX',
                ),
                const SizedBox(height: 12),
                _SearchField(
                  label: 'Destino',
                  icon: Icons.flight_land,
                  value: 'Cancún · CUN',
                ),
                const SizedBox(height: 12),
                const Row(
                  children: [
                    Expanded(
                      child: _SearchField(
                        label: 'Salida',
                        icon: Icons.calendar_today_outlined,
                        value: '18 nov 2026',
                      ),
                    ),
                    SizedBox(width: 12),
                    SizedBox(
                      width: 112,
                      child: _SearchField(
                        label: 'Pasajeros',
                        icon: Icons.person_outline,
                        value: '1 adulto',
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                FilledButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FlightResultsScreen(),
                    ),
                  ),
                  icon: const Icon(Icons.search),
                  label: const Text('Buscar vuelos'),
                  style: FilledButton.styleFrom(
                    backgroundColor: LightColors.accent,
                    foregroundColor: LightColors.text,
                    minimumSize: const Size.fromHeight(54),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Un cambio de aire',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 19,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Text(
                'Ver destinos',
                style: TextStyle(
                  color: LightColors.primary,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 178,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    'lib/assets/figma/mar_caribe.png',
                    fit: BoxFit.cover,
                  ),
                  const Positioned(
                    left: 20,
                    bottom: 20,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'EL CARIBE TE LLAMA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        SizedBox(height: 5),
                        Text(
                          'Cancún, a tu ritmo',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 25,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Playas infinitas. Nuevas historias.',
                          style: TextStyle(color: Colors.white, fontSize: 12),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      selectedIndex: 0,
    );
  }
}

class FlightResultsScreen extends StatelessWidget {
  const FlightResultsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _MobileScaffold(
      title: 'México → Cancún',
      subtitle: 'Solo ida · 1 adulto · Turista',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const _DateSelector(),
          const SizedBox(height: 8),
          const Text(
            '3 vuelos · 18 nov 2026',
            style: TextStyle(color: LightColors.muted, fontSize: 13),
          ),
          const SizedBox(height: 12),
          _FlightResultCard(
            number: 'aera · AE 204',
            departure: '10:30',
            arrival: '13:45',
            price: '\$2,850',
            recommended: true,
            onSelect: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FlightDetailScreen()),
            ),
          ),
          const SizedBox(height: 12),
          _FlightResultCard(
            number: 'aera · AE 208',
            departure: '13:45',
            arrival: '17:00',
            price: '\$3,120',
            onSelect: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FlightDetailScreen()),
            ),
          ),
          const SizedBox(height: 12),
          _FlightResultCard(
            number: 'aera · AE 212',
            departure: '18:10',
            arrival: '21:25',
            price: '\$3,490',
            onSelect: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const FlightDetailScreen()),
            ),
          ),
        ],
      ),
      selectedIndex: 1,
      onBack: () => Navigator.pop(context),
    );
  }
}

class FlightDetailScreen extends StatelessWidget {
  const FlightDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _MobileScaffold(
      title: 'Tu vuelo, en detalle',
      subtitle: 'Revisa tu viaje antes de continuar',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const _StepIndicator(active: 0),
          const SizedBox(height: 12),
          const _BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'MIÉ. 18 NOV 2026',
                  style: TextStyle(
                    color: LightColors.muted,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '10:30',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'MEX',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                    Icon(Icons.flight, color: LightColors.primary),
                    SizedBox(width: 20),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '13:45',
                            style: TextStyle(
                              color: LightColors.text,
                              fontSize: 28,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            'CUN',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const _BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Turista Flex',
                  style: TextStyle(
                    color: LightColors.text,
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 10),
                Text('1 maleta de cabina de 10 kg'),
                SizedBox(height: 8),
                Text('1 maleta documentada de 23 kg'),
                SizedBox(height: 8),
                Text('Cambios sin cargo, aplica diferencia'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          const _BorderCard(
            child: Column(
              children: [
                _PriceRow('Tarifa base', '\$2,150'),
                _PriceRow('TUA e impuestos', '\$700'),
                _PriceRow('Asiento estándar', 'Incluido'),
                Divider(),
                _PriceRow('Total · MXN', '\$2,850', bold: true),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SeatSelectionScreen()),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LightColors.accent,
              foregroundColor: LightColors.text,
              minimumSize: const Size.fromHeight(54),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Elegir mi asiento',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      selectedIndex: 1,
      onBack: () => Navigator.pop(context),
    );
  }
}

class SeatSelectionScreen extends StatefulWidget {
  const SeatSelectionScreen({super.key});

  @override
  State<SeatSelectionScreen> createState() => _SeatSelectionScreenState();
}

class _SeatSelectionScreenState extends State<SeatSelectionScreen> {
  String _selectedSeat = '12A';

  @override
  Widget build(BuildContext context) {
    final seats = [
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
      ['A', 'B', 'C', 'D', 'E', 'F'],
    ];
    return _MobileScaffold(
      title: 'Tu lugar en las nubes',
      subtitle: 'AE 204 · MEX → CUN · 18 nov 2026',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
        children: [
          const _StepIndicator(active: 1),
          const SizedBox(height: 12),
          _BorderCard(
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: [
                for (var row = 0; row < seats.length; row++)
                  ...seats[row].asMap().entries.map((entry) {
                    final column = entry.key;
                    final seat = '${row + 10}${entry.value}';
                    if ((row + column) % 5 == 0) {
                      return const SizedBox(width: 48, height: 48);
                    }
                    final isSelected = seat == _selectedSeat;
                    return SizedBox(
                      width: 48,
                      height: 48,
                      child: OutlinedButton(
                        onPressed: () => setState(() => _selectedSeat = seat),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: isSelected
                              ? const Color(0xFFE3F2E8)
                              : LightColors.surface,
                          foregroundColor: LightColors.text,
                          side: BorderSide(
                            color: isSelected
                                ? LightColors.primary
                                : LightColors.border,
                            width: isSelected ? 2 : 1,
                          ),
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          entry.value,
                          style: const TextStyle(fontWeight: FontWeight.w700),
                        ),
                      ),
                    );
                  }),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF4FAF6),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: LightColors.primary),
            ),
            child: Row(
              children: [
                const Icon(Icons.event_seat, color: LightColors.primary),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    '$_selectedSeat · Ventanilla',
                    style: const TextStyle(
                      color: LightColors.text,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                const Text('Incluido'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const ReservationConfirmedScreen(),
              ),
            ),
            style: FilledButton.styleFrom(
              backgroundColor: LightColors.accent,
              foregroundColor: LightColors.text,
              minimumSize: const Size.fromHeight(54),
            ),
            child: const Text(
              'Continuar al pago',
              style: TextStyle(fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
      selectedIndex: 1,
      onBack: () => Navigator.pop(context),
    );
  }
}

class ReservationConfirmedScreen extends StatelessWidget {
  const ReservationConfirmedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return _MobileScaffold(
      title: 'Confirmación',
      body: ListView(
        padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
        children: [
          const _StepIndicator(active: 2),
          const SizedBox(height: 20),
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: LightColors.primary),
            ),
            child: const Icon(
              Icons.check,
              size: 32,
              color: LightColors.primary,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            '¡Nos vamos a Cancún!',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: LightColors.text,
              fontSize: 24,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 20),
          const _BorderCard(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('CÓDIGO DE RESERVA'),
                Text(
                  'A7K9Q2',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontSize: 24,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                Divider(),
                _PriceRow('Pasajera', 'Valeria Morales'),
                _PriceRow('Asiento', '12A · Ventanilla'),
                _PriceRow('Total pagado', '\$2,850 MXN', bold: true),
              ],
            ),
          ),
          const SizedBox(height: 12),
          FilledButton(
            onPressed: () =>
                Navigator.popUntil(context, (route) => route.isFirst),
            style: FilledButton.styleFrom(
              backgroundColor: LightColors.accent,
              foregroundColor: LightColors.text,
              minimumSize: const Size.fromHeight(54),
            ),
            child: const Text('Ver mi reserva'),
          ),
        ],
      ),
      selectedIndex: 1,
    );
  }
}

class _MobileScaffold extends StatelessWidget {
  const _MobileScaffold({
    required this.body,
    required this.selectedIndex,
    this.title,
    this.subtitle,
    this.onBack,
  });

  final Widget body;
  final int selectedIndex;
  final String? title;
  final String? subtitle;
  final VoidCallback? onBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      appBar: title == null
          ? null
          : AppBar(
              backgroundColor: LightColors.background,
              foregroundColor: LightColors.text,
              elevation: 0,
              leading: IconButton(
                icon: const Icon(Icons.arrow_back),
                onPressed: onBack ?? () => Navigator.pop(context),
              ),
              title: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title!,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 20,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (subtitle != null)
                    Text(
                      subtitle!,
                      style: const TextStyle(
                        color: LightColors.muted,
                        fontSize: 12,
                      ),
                    ),
                ],
              ),
            ),
      body: SafeArea(top: title == null, bottom: false, child: body),
      bottomNavigationBar: _BottomNavigation(selectedIndex: selectedIndex),
    );
  }
}

class _BottomNavigation extends StatelessWidget {
  const _BottomNavigation({required this.selectedIndex});

  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      height: 72,
      backgroundColor: LightColors.surface,
      indicatorColor: const Color(0xFFE3F2E8),
      selectedIndex: selectedIndex,
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Inicio'),
        NavigationDestination(
          icon: Icon(Icons.confirmation_number_outlined),
          label: 'Mis vuelos',
        ),
        NavigationDestination(
          icon: Icon(Icons.bar_chart_outlined),
          label: 'Actividad',
        ),
        NavigationDestination(
          icon: Icon(Icons.person_outline),
          label: 'Perfil',
        ),
      ],
    );
  }
}

class _SearchField extends StatelessWidget {
  const _SearchField({
    required this.label,
    required this.icon,
    required this.value,
  });

  final String label;
  final IconData icon;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(color: LightColors.muted, fontSize: 12),
        ),
        const SizedBox(height: 6),
        Container(
          height: 54,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: LightColors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: LightColors.border),
          ),
          child: Row(
            children: [
              Icon(icon, size: 19, color: LightColors.primary),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: LightColors.text, fontSize: 15),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _BorderCard extends StatelessWidget {
  const _BorderCard({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LightColors.primary),
      ),
      child: child,
    );
  }
}

class _DateSelector extends StatelessWidget {
  const _DateSelector();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final date in const [
          ('MAR 17', '\$2,950'),
          ('MIÉ 18', '\$2,850'),
          ('JUE 19', '\$3,120'),
        ])
          Expanded(
            child: Container(
              height: 64,
              margin: const EdgeInsets.symmetric(horizontal: 4),
              decoration: BoxDecoration(
                color: date.$1 == 'MIÉ 18'
                    ? const Color(0xFFF4FAF6)
                    : LightColors.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: date.$1 == 'MIÉ 18'
                      ? LightColors.primary
                      : LightColors.border,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(date.$1, style: const TextStyle(fontSize: 11)),
                  Text(
                    date.$2,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 16,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _FlightResultCard extends StatelessWidget {
  const _FlightResultCard({
    required this.number,
    required this.departure,
    required this.arrival,
    required this.price,
    required this.onSelect,
    this.recommended = false,
  });

  final String number;
  final String departure;
  final String arrival;
  final String price;
  final VoidCallback onSelect;
  final bool recommended;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: recommended ? const Color(0xFFF4FAF6) : LightColors.surface,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: LightColors.primary),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                number,
                style: const TextStyle(color: LightColors.muted, fontSize: 12),
              ),
              const Spacer(),
              if (recommended)
                const Text(
                  'Mejor opción',
                  style: TextStyle(
                    color: LightColors.primary,
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  departure,
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Icon(Icons.flight, size: 18, color: LightColors.primary),
              Expanded(
                child: Text(
                  arrival,
                  textAlign: TextAlign.right,
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 27,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const Divider(height: 24),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      color: LightColors.text,
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Text(
                    'MXN · impuestos incluidos',
                    style: TextStyle(color: LightColors.muted, fontSize: 11),
                  ),
                ],
              ),
              const Spacer(),
              OutlinedButton(
                onPressed: onSelect,
                style: OutlinedButton.styleFrom(
                  foregroundColor: LightColors.primary,
                  side: const BorderSide(color: LightColors.primary),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Elegir'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StepIndicator extends StatelessWidget {
  const _StepIndicator({required this.active});

  final int active;

  @override
  Widget build(BuildContext context) {
    const labels = ['Vuelo', 'Asiento', 'Confirmación'];
    return Row(
      children: [
        for (var index = 0; index < labels.length; index++)
          Expanded(
            child: Container(
              padding: const EdgeInsets.only(bottom: 8),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(
                    color: index <= active
                        ? LightColors.primary
                        : const Color(0xFFD4E5D9),
                    width: 3,
                  ),
                ),
              ),
              child: Text(
                labels[index],
                style: TextStyle(
                  color: index <= active
                      ? LightColors.primary
                      : LightColors.muted,
                  fontSize: 12,
                  fontWeight: index <= active
                      ? FontWeight.w700
                      : FontWeight.w400,
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _PriceRow extends StatelessWidget {
  const _PriceRow(this.label, this.value, {this.bold = false});

  final String label;
  final String value;
  final bool bold;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                color: LightColors.muted,
                fontWeight: bold ? FontWeight.w700 : FontWeight.w400,
              ),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              color: LightColors.text,
              fontWeight: bold ? FontWeight.w700 : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
