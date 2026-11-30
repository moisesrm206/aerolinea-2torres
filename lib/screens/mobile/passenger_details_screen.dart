import 'package:flutter/material.dart';

import '../../models/pasajero_reservacion.dart';
import '../../models/usuario.dart';
import '../../styles/light/light_colors.dart';

/// Captura los datos personales y el asiento de cada pasajero de la reserva.
class PassengerDetailsScreen extends StatefulWidget {
  const PassengerDetailsScreen({
    super.key,
    required this.adultos,
    required this.ninos,
    required this.bebes,
    required this.fechaSalida,
    required this.usuarioTitular,
  }) : assert(adultos >= 0),
       assert(ninos >= 0),
       assert(bebes >= 0);

  final int adultos;
  final int ninos;
  final int bebes;
  final DateTime fechaSalida;
  final Usuario usuarioTitular;

  @override
  State<PassengerDetailsScreen> createState() => _PassengerDetailsScreenState();
}

class _PassengerDetailsScreenState extends State<PassengerDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  late final List<_PassengerFormData> _pasajeros;
  bool _intentoConfirmar = false;

  @override
  void initState() {
    super.initState();
    _pasajeros = [];
    for (var i = 0; i < widget.adultos; i++) {
      final esTitular = i == 0;
      _pasajeros.add(
        _PassengerFormData(
          tipo: TipoPasajero.adulto,
          nombre: esTitular ? widget.usuarioTitular.nombreCompleto : '',
          nacimiento: esTitular
              ? widget.usuarioTitular.datosCliente?.fechaNacimiento
              : null,
          documento: esTitular
              ? widget.usuarioTitular.datosCliente?.pasaporte ?? ''
              : '',
        ),
      );
    }
    for (var i = 0; i < widget.ninos; i++) {
      _pasajeros.add(_PassengerFormData(tipo: TipoPasajero.nino));
    }
    for (var i = 0; i < widget.bebes; i++) {
      _pasajeros.add(_PassengerFormData(tipo: TipoPasajero.bebe));
    }
  }

  @override
  void dispose() {
    for (final pasajero in _pasajeros) {
      pasajero.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      appBar: AppBar(
        backgroundColor: LightColors.background,
        foregroundColor: LightColors.text,
        elevation: 0,
        title: const Text(
          'Datos de pasajeros',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Form(
          key: _formKey,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
            children: [
              Text(
                'Completa los datos de ${_pasajeros.length} '
                '${_pasajeros.length == 1 ? 'pasajero' : 'pasajeros'}',
                style: const TextStyle(color: LightColors.muted, fontSize: 14),
              ),
              const SizedBox(height: 16),
              for (var i = 0; i < _pasajeros.length; i++) ...[
                _construirTarjetaPasajero(i),
                const SizedBox(height: 14),
              ],
              if (_pasajeros.isEmpty)
                const _MessageCard(
                  message: 'Agrega al menos un pasajero para continuar.',
                ),
              const SizedBox(height: 8),
              SizedBox(
                height: 52,
                child: FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: LightColors.primary,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                  onPressed: _confirmar,
                  child: const Text(
                    'Confirmar pasajeros',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _construirTarjetaPasajero(int index) {
    final pasajero = _pasajeros[index];
    final categoria = pasajero.tipo.etiqueta;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LightColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: LightColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  'Pasajero ${index + 1}',
                  style: const TextStyle(
                    color: LightColors.text,
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  color: LightColors.navIndicator,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 6,
                  ),
                  child: Text(
                    categoria,
                    style: const TextStyle(
                      color: LightColors.primary,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _campoTexto(
            controller: pasajero.nombre,
            label: 'Nombre completo',
            icon: Icons.person_outline,
            validator: (value) =>
                _validarRequerido(value, 'el nombre completo'),
            textCapitalization: TextCapitalization.words,
          ),
          const SizedBox(height: 12),
          _campoFechaNacimiento(pasajero),
          const SizedBox(height: 12),
          _campoTexto(
            controller: pasajero.documento,
            label: 'Documento o pasaporte',
            icon: Icons.badge_outlined,
            validator: (value) =>
                _validarRequerido(value, 'el documento o pasaporte'),
            textCapitalization: TextCapitalization.characters,
          ),
        ],
      ),
    );
  }

  Widget _campoFechaNacimiento(_PassengerFormData pasajero) {
    final fecha = pasajero.nacimiento;
    final error = _intentoConfirmar ? pasajero.errorNacimiento : null;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        InkWell(
          onTap: () => _seleccionarNacimiento(pasajero),
          borderRadius: BorderRadius.circular(12),
          child: InputDecorator(
            decoration: InputDecoration(
              labelText: 'Fecha de nacimiento',
              prefixIcon: const Icon(Icons.calendar_today_outlined),
              errorText: error,
              filled: true,
              fillColor: LightColors.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: LightColors.border),
              ),
            ),
            child: Text(
              fecha == null ? 'Selecciona la fecha' : _formatearFecha(fecha),
              style: TextStyle(
                color: fecha == null ? LightColors.muted : LightColors.text,
                fontSize: 14,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _seleccionarNacimiento(_PassengerFormData pasajero) async {
    final fechaSalida = DateUtils.dateOnly(widget.fechaSalida);
    final ultimaFecha = fechaSalida.isBefore(DateTime(1900))
        ? DateTime(1900)
        : fechaSalida;
    final fecha = await showDatePicker(
      context: context,
      initialDate:
          pasajero.nacimiento != null &&
              !DateUtils.dateOnly(pasajero.nacimiento!).isAfter(ultimaFecha)
          ? DateUtils.dateOnly(pasajero.nacimiento!)
          : ultimaFecha,
      firstDate: DateTime(1900),
      lastDate: ultimaFecha,
      helpText: 'Selecciona la fecha de nacimiento',
      cancelText: 'Cancelar',
      confirmText: 'Aceptar',
    );
    if (fecha == null || !mounted) return;
    setState(() {
      pasajero.nacimiento = fecha;
      pasajero.errorNacimiento = null;
    });
  }

  Widget _campoTexto({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextCapitalization textCapitalization = TextCapitalization.none,
  }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      textCapitalization: textCapitalization,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        filled: true,
        fillColor: LightColors.surface,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: LightColors.border),
        ),
      ),
    );
  }

  String? _validarRequerido(String? value, String campo) {
    if (value == null || value.trim().isEmpty) {
      return 'Ingresa $campo.';
    }
    return null;
  }

  void _confirmar() {
    FocusScope.of(context).unfocus();
    setState(() {
      _intentoConfirmar = true;
      for (final pasajero in _pasajeros) {
        pasajero.errorNacimiento = _validarNacimiento(pasajero);
      }
    });

    final camposValidos = _formKey.currentState?.validate() ?? false;
    final fechasValidas = _pasajeros.every(
      (pasajero) => pasajero.errorNacimiento == null,
    );
    if (!camposValidos || !fechasValidas || _pasajeros.isEmpty) return;

    final resultado = _pasajeros
        .map(
          (pasajero) => PasajeroReservacion(
            nombreCompleto: pasajero.nombre.text.trim(),
            fechaNacimiento: pasajero.nacimiento!,
            documentoPasaporte: pasajero.documento.text.trim(),
            tipoPasajero: pasajero.tipo,
            asiento: '',
          ),
        )
        .toList(growable: false);
    Navigator.pop(context, resultado);
  }

  String? _validarNacimiento(_PassengerFormData pasajero) {
    final nacimiento = pasajero.nacimiento;
    if (nacimiento == null) return 'Selecciona la fecha de nacimiento.';
    final fechaNac = DateUtils.dateOnly(nacimiento);
    final fechaSalida = DateUtils.dateOnly(widget.fechaSalida);
    if (fechaNac.isAfter(fechaSalida)) {
      return 'La fecha debe ser igual o anterior a la salida.';
    }

    final edad = _edadEnFecha(fechaNac, fechaSalida);
    final coincide = switch (pasajero.tipo) {
      TipoPasajero.adulto => edad >= 12,
      TipoPasajero.nino => edad >= 2 && edad < 12,
      TipoPasajero.bebe => edad < 2,
    };
    if (!coincide) {
      final rango = switch (pasajero.tipo) {
        TipoPasajero.adulto => '12 años o más',
        TipoPasajero.nino => 'de 2 a 11 años',
        TipoPasajero.bebe => 'menor de 2 años',
      };
      return 'La edad a la fecha de salida debe corresponder a $rango.';
    }
    return null;
  }

  int _edadEnFecha(DateTime nacimiento, DateTime referencia) {
    var edad = referencia.year - nacimiento.year;
    if (referencia.month < nacimiento.month ||
        (referencia.month == nacimiento.month &&
            referencia.day < nacimiento.day)) {
      edad--;
    }
    return edad;
  }

  String _formatearFecha(DateTime fecha) {
    final dia = fecha.day.toString().padLeft(2, '0');
    final mes = fecha.month.toString().padLeft(2, '0');
    return '$dia/$mes/${fecha.year}';
  }
}

class _PassengerFormData {
  _PassengerFormData({
    required this.tipo,
    String nombre = '',
    this.nacimiento,
    String documento = '',
  }) : nombre = TextEditingController(text: nombre),
       documento = TextEditingController(text: documento);

  final TipoPasajero tipo;
  final TextEditingController nombre;
  final TextEditingController documento;
  DateTime? nacimiento;
  String? errorNacimiento;

  void dispose() {
    nombre.dispose();
    documento.dispose();
  }
}

class _MessageCard extends StatelessWidget {
  const _MessageCard({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: LightColors.warningBackground,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        message,
        style: const TextStyle(color: LightColors.warningText),
      ),
    );
  }
}
