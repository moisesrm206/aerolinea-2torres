import 'package:aerolinea/screens/auth/login_screen.dart';
import 'package:aerolinea/services/perfil_service.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';


import '../../styles/light/light_colors.dart';
import 'aera_club_screen.dart';
import 'estadisticas_personales_screen.dart';
import 'facturacion_screen.dart';
import 'home_cliente_screen.dart';

import 'mis_vuelos_screen.dart';
import 'widgets/app_bottom_navigation.dart';
import 'widgets/flight_flow_widgets.dart';

// Nombres posibles de cada campo dentro del documento de USUARIOS.
// Reemplaza o reordena según lo que veas en la consola de Firebase.
const _candPasaporte = [
  'pasaporte', 'numero_pasaporte', 'passport', 'pasaporte.numero',
];
const _candPais = [
  'pais_emisor', 'pais_emision', 'pais_pasaporte',
  'pasaporte.pais_emisor', 'nacionalidad',
];
const _candVence = [
  'vencimiento_pasaporte', 'fecha_vencimiento_pasaporte',
  'pasaporte_vencimiento', 'pasaporte.vencimiento', 'vencimiento',
];
const _candAsiento = [
  'asiento_preferido', 'preferencia_asiento',
  'preferencias.asiento', 'preferencias.asiento_preferido',
];
const _candDieta = [
  'preferencia_alimentos', 'alimentos', 'dieta', 'preferencia_comida',
  'preferencias.alimentos', 'preferencias.comida',
];
const _candIdCliente = ['id_cliente', 'numero_cliente', 'id_socio'];

String _txt(dynamic v) {
  if (v == null) return '';
  if (v is Timestamp) {
    final d = v.toDate();
    return '${d.day.toString().padLeft(2, '0')}/'
        '${d.month.toString().padLeft(2, '0')}/${d.year}';
  }
  return v.toString();
}

DateTime? _parseFecha(String t) {
  final m = RegExp(r'^(\d{1,2})/(\d{1,2})/(\d{4})$').firstMatch(t);
  if (m != null) {
    final dia = int.parse(m.group(1)!);
    final mes = int.parse(m.group(2)!);
    final anio = int.parse(m.group(3)!);
    final f = DateTime(anio, mes, dia);
    return (f.month == mes && f.day == dia) ? f : null;
  }
  return DateTime.tryParse(t);
}

/// Pantalla: Mi perfil y documentos (Figma node 72:2).
class MiPerfilScreen extends StatefulWidget {
  const MiPerfilScreen({super.key});

  @override
  State<MiPerfilScreen> createState() => _MiPerfilScreenState();
}

class _MiPerfilScreenState extends State<MiPerfilScreen> {
  final _service = PerfilService();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passportController = TextEditingController();
  final _countryController = TextEditingController();
  final _expirationController = TextEditingController();
  final _seatController = TextEditingController();
  final _dietController = TextEditingController();

  PerfilData? _perfil;
  PerfilCampo? _cPasaporte, _cPais, _cVence, _cAsiento, _cDieta;
  String _nombreMostrado = '';
  String _idCliente = '';
  bool _cargando = true;
  bool _guardando = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _cargar();
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passportController.dispose();
    _countryController.dispose();
    _expirationController.dispose();
    _seatController.dispose();
    _dietController.dispose();
    super.dispose();
  }

  Future<void> _cargar() async {
    setState(() {
      _cargando = true;
      _error = null;
    });
    try {
      final p = await _service.cargar();
      if (!mounted) return;
      final d = p.datos;

      _cPasaporte = p.resolver(_candPasaporte);
      _cPais = p.resolver(_candPais);
      _cVence = p.resolver(_candVence);
      _cAsiento = p.resolver(_candAsiento);
      _cDieta = p.resolver(_candDieta);

      final nombre = (d['nombre_completo'] ?? '').toString();
      _nombreMostrado = nombre.isEmpty ? 'Cliente' : nombre;
      _nameController.text = nombre;
      _emailController.text = (d['correo'] ??
              FirebaseAuth.instance.currentUser?.email ??
              '')
          .toString();
      _phoneController.text = (d['telefono'] ?? '').toString();
      _passportController.text = _txt(_cPasaporte!.valor);
      _countryController.text = _txt(_cPais!.valor);
      _expirationController.text = _txt(_cVence!.valor);
      _seatController.text = _txt(_cAsiento!.valor);
      _dietController.text = _txt(_cDieta!.valor);

      final idc = p.resolver(_candIdCliente).valor;
      _idCliente = idc != null
          ? idc.toString()
          : 'CL-${p.uid.substring(0, p.uid.length < 6 ? p.uid.length : 6).toUpperCase()}';

      setState(() {
        _perfil = p;
        _cargando = false;
      });
    } catch (e) {
      debugPrint('Error al cargar el perfil: $e');
      if (!mounted) return;
      setState(() {
        _error = 'No se pudo cargar tu perfil.';
        _cargando = false;
      });
    }
  }

  void _mostrar(String mensaje, {bool exito = false}) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(mensaje),
          backgroundColor: exito ? LightColors.primary : null,
        ),
      );
  }

  Future<void> _guardar() async {
    final p = _perfil;
    if (p == null || _guardando) return;

    final nombre = _nameController.text.trim();
    if (nombre.isEmpty) {
      _mostrar('El nombre completo no puede estar vacío.');
      return;
    }

    // El vencimiento conserva su tipo original: fecha si ya era fecha.
    dynamic vence;
    final textoVence = _expirationController.text.trim();
    if (textoVence.isEmpty) {
      vence = null;
    } else if (_cVence!.valor is Timestamp) {
      final f = _parseFecha(textoVence);
      if (f == null) {
        _mostrar('El vencimiento debe tener el formato dd/mm/aaaa.');
        return;
      }
      vence = Timestamp.fromDate(f);
    } else {
      vence = textoVence;
    }

    setState(() => _guardando = true);
    try {
      await p.ref.update({
        'nombre_completo': nombre,
        'telefono': _phoneController.text.trim(),
        _cPasaporte!.ruta: _passportController.text.trim(),
        _cPais!.ruta: _countryController.text.trim(),
        _cVence!.ruta: vence,
        _cAsiento!.ruta: _seatController.text.trim(),
        _cDieta!.ruta: _dietController.text.trim(),
      });
      if (!mounted) return;
      setState(() => _nombreMostrado = nombre);
      _mostrar('Cambios guardados correctamente.', exito: true);
    } catch (e) {
      debugPrint('Error al guardar el perfil: $e');
      if (mounted) _mostrar('No se pudieron guardar los cambios.');
    } finally {
      if (mounted) setState(() => _guardando = false);
    }
  }

  Future<void> _cerrarSesion() async {
    await FirebaseAuth.instance.signOut();
    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  void _onBottomNav(int index) {
    if (index == 3) return;
    if (index == 0) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const HomeClienteScreen()),
      );
    } else if (index == 1) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const MisVuelosScreen()),
      );
    } else if (index == 2) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const EstadisticasPersonalesScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: LightColors.background,
      body: SafeArea(
        bottom: false,
        child: _cargando
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            _error!,
                            style: const TextStyle(
                              color: LightColors.text,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 16),
                          PrimaryActionButton(
                            label: 'Reintentar',
                            onPressed: _cargar,
                          ),
                        ],
                      ),
                    ),
                  )
                : _contenido(),
      ),
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: 3,
        onSelect: _onBottomNav,
      ),
    );
  }

  Widget _contenido() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      children: [
        // Cabecera móvil
        Row(
          children: const [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Mi perfil',
                    style: TextStyle(
                      color: LightColors.text,
                      fontSize: 24,
                      fontWeight: FontWeight.w700,
                      height: 1.4,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    'Tus datos, listos para el próximo viaje',
                    style: TextStyle(
                      color: LightColors.muted,
                      fontSize: 12,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 20),

        // Card: Datos de contacto
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                _nombreMostrado,
                style: const TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Cuenta de cliente · $_idCliente',
                style: const TextStyle(
                  color: LightColors.muted,
                  fontSize: 12,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              _ProfileInputField(
                label: 'Nombre completo',
                controller: _nameController,
              ),
              const SizedBox(height: 12),
              _ProfileInputField(
                label: 'Correo electrónico',
                controller: _emailController,
                enabled: false, // es el correo de acceso (Firebase Auth)
              ),
              const SizedBox(height: 12),
              _ProfileInputField(
                label: 'Teléfono',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Card: Documento de viaje
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Documento de viaje',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              _ProfileInputField(
                label: 'Pasaporte',
                controller: _passportController,
              ),
              const SizedBox(height: 12),
              _ProfileInputField(
                label: 'País emisor',
                controller: _countryController,
              ),
              const SizedBox(height: 12),
              _ProfileInputField(
                label: 'Vencimiento',
                controller: _expirationController,
                keyboardType: TextInputType.datetime,
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),

        // Card: Tus preferencias
        BorderCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Tus preferencias',
                style: TextStyle(
                  color: LightColors.text,
                  fontSize: 17,
                  fontWeight: FontWeight.w700,
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 14),
              _ProfileInputField(
                label: 'Asiento preferido',
                controller: _seatController,
              ),
              const SizedBox(height: 12),
              _ProfileInputField(
                label: 'Preferencia de alimentos',
                controller: _dietController,
              ),
              const SizedBox(height: 16),

              // Enlace a Aera Club
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const AeraClubScreen()),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Aera Club · Ver mis puntos y beneficios',
                      style: TextStyle(
                        color: LightColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                    Icon(Icons.chevron_right,
                        size: 20, color: LightColors.primary),
                  ],
                ),
              ),
              const SizedBox(height: 14),
              const Divider(color: LightColors.border, height: 1),
              const SizedBox(height: 14),

              // Enlace a Facturación
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const FacturacionScreen(),
                    ),
                  );
                },
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Facturación · Solicitar o consultar facturas',
                      style: TextStyle(
                        color: LightColors.primary,
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        height: 1.4,
                      ),
                    ),
                    Icon(Icons.chevron_right,
                        size: 20, color: LightColors.primary),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // Acciones
        PrimaryActionButton(
          label: _guardando ? 'Guardando...' : 'Guardar cambios',
          onPressed: _guardar,
        ),
        const SizedBox(height: 12),
        PrimaryActionButton(
          label: 'Cerrar sesión',
          background: LightColors.surface,
          foreground: LightColors.text,
          onPressed: _cerrarSesion,
        ),
      ],
    );
  }
}

class _ProfileInputField extends StatelessWidget {
  const _ProfileInputField({
    required this.label,
    required this.controller,
    this.enabled = true,
    this.keyboardType,
  });

  final String label;
  final TextEditingController controller;
  final bool enabled;
  final TextInputType? keyboardType;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: LightColors.muted,
            fontSize: 12,
            height: 1.4,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color: LightColors.background,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(color: LightColors.border),
          ),
          child: TextField(
            controller: controller,
            enabled: enabled,
            keyboardType: keyboardType,
            style: TextStyle(
              color: enabled ? LightColors.text : LightColors.muted,
              fontSize: 14,
              height: 1.4,
            ),
            decoration: const InputDecoration(
              border: InputBorder.none,
              isDense: true,
              contentPadding: EdgeInsets.symmetric(vertical: 13),
            ),
          ),
        ),
      ],
    );
  }
}