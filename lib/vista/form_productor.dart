import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/productor.dart';
import 'package:proyecto_dam/sensores.dart';
import 'package:proyecto_dam/vista/appbar.dart';
import 'package:proyecto_dam/modelo/seguridad.dart';

class FormProductor extends StatefulWidget {
  final Usuario? productorEditar;

  const FormProductor({super.key, this.productorEditar});

  @override
  State<FormProductor> createState() => _FormProductorState();
}

class _FormProductorState extends State<FormProductor> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nombreCtrl;
  late final TextEditingController _aPaternoCtrl;
  late final TextEditingController _aMaternoCtrl;
  late final TextEditingController _telefonoCtrl;
  late final TextEditingController _direccionCtrl;
  late final TextEditingController _municipioCtrl;
  late final TextEditingController _correoCtrl;
  late final TextEditingController _passwordCtrl;

  double? _latitud;
  double? _longitud;
  bool _cargandoUbicacion = false;
  bool _estatus = true;

  @override
  void initState() {
    super.initState();
    final u = widget.productorEditar;
    _nombreCtrl = TextEditingController(text: u?.nombre ?? '');
    _aPaternoCtrl = TextEditingController(text: u?.a_paterno ?? '');
    _aMaternoCtrl = TextEditingController(text: u?.a_materno ?? '');
    _telefonoCtrl = TextEditingController(text: u?.no_telefono ?? '');
    _direccionCtrl = TextEditingController(text: u?.direccion ?? '');
    _municipioCtrl = TextEditingController(text: u?.municipio ?? '');
    _correoCtrl = TextEditingController(text: u?.correo ?? '');
    _passwordCtrl = TextEditingController();
    _estatus = u?.estatus ?? true;
    _latitud = u?.latitud;
    _longitud = u?.longitud;
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _aPaternoCtrl.dispose();
    _aMaternoCtrl.dispose();
    _telefonoCtrl.dispose();
    _direccionCtrl.dispose();
    _municipioCtrl.dispose();
    _correoCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _obtenerUbicacion() async {
    setState(() => _cargandoUbicacion = true);
    try {
      final pos = await SensoresProductor.obtenerUbicacionActual();
      if (!mounted) return;
      setState(() {
        _latitud = pos.latitude;
        _longitud = pos.longitude;
      });
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(e.toString().replaceFirst('Exception: ', '')),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      if (mounted) {
        setState(() => _cargandoUbicacion = false);
      }
    }
  }

    void _guardar() {
    if (!_formKey.currentState!.validate()) return;

    final editando = widget.productorEditar != null;

    if (editando) {
      final actual = widget.productorEditar!;
      actual.nombre = _nombreCtrl.text.trim();
      actual.a_paterno = _aPaternoCtrl.text.trim();
      actual.a_materno = _aMaternoCtrl.text.trim();
      actual.no_telefono = _telefonoCtrl.text.trim();
      actual.direccion = _direccionCtrl.text.trim();
      actual.municipio = _municipioCtrl.text.trim();
      actual.correo = _correoCtrl.text.trim();
      if (_passwordCtrl.text.isNotEmpty) {
        // solo se vuelve a cifrar si escribieron una contraseña nueva
        actual.password = Seguridad.crearCredencial(_passwordCtrl.text);
      }
      actual.estatus = _estatus;
      actual.latitud = _latitud;
      actual.longitud = _longitud;
      Navigator.pop(context, actual);
    } else {
      final credencial = Seguridad.crearCredencial(_passwordCtrl.text);
      debugPrint('Credencial guardada (sal:hash): $credencial');

      final nuevo = Usuario(
        id: 0,
        nombre: _nombreCtrl.text.trim(),
        a_paterno: _aPaternoCtrl.text.trim(),
        a_materno: _aMaternoCtrl.text.trim(),
        no_telefono: _telefonoCtrl.text.trim(),
        direccion: _direccionCtrl.text.trim(),
        municipio: _municipioCtrl.text.trim(),
        estatus: _estatus,
        correo: _correoCtrl.text.trim(),
        password: credencial,
        rol: 'Productor',
        latitud: _latitud,
        longitud: _longitud,
      );
      Navigator.pop(context, nuevo);
    }
  }

  InputDecoration _decoracion(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: TextStyle(color: Estilo.colorBlancoSuave),
      enabledBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Estilo.colorBlancoSuave),
      ),
      focusedBorder: OutlineInputBorder(
        borderSide: BorderSide(color: Estilo.colorVerdeLima, width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final editando = widget.productorEditar != null;
    final tieneCoords = _latitud != null && _longitud != null;

    return Scaffold(
      backgroundColor: Estilo.colorMarronRojizo,
      appBar: appbar(context, editando ? 'Editar Productor' : 'Nuevo Productor'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nombreCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Nombre'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _aPaternoCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Apellido paterno'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _aMaternoCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Apellido materno'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _telefonoCtrl,
                keyboardType: TextInputType.phone,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Teléfono'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _direccionCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Dirección'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _municipioCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Municipio'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _correoCtrl,
                keyboardType: TextInputType.emailAddress,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Correo'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _passwordCtrl,
                obscureText: true,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Contraseña'),
                validator: (v) =>
                    (widget.productorEditar == null && (v == null || v.isEmpty))
                        ? 'Campo obligatorio'
                        : null,
              ),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  foregroundColor: Estilo.colorAmarilloMostaza,
                  side: BorderSide(color: Estilo.colorAmarilloMostaza),
                  minimumSize: const Size(double.infinity, 46),
                ),
                onPressed: _cargandoUbicacion ? null : _obtenerUbicacion,
                icon: _cargandoUbicacion
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(strokeWidth: 2),
                      )
                    : const Icon(Icons.my_location),
                label: Text(
                  _cargandoUbicacion
                      ? 'Obteniendo GPS...'
                      : 'Obtener ubicación actual',
                ),
              ),
              if (tieneCoords) ...[
                const SizedBox(height: 8),
                Text(
                  'Lat: ${_latitud!.toStringAsFixed(6)}, Lng: ${_longitud!.toStringAsFixed(6)}',
                  style: Estilo.textoChico,
                  textAlign: TextAlign.center,
                ),
              ],
              const SizedBox(height: 24),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Estilo.colorVerdeFuerte,
                  foregroundColor: Estilo.colorBlancoSuave,
                  minimumSize: const Size(double.infinity, 50),
                ),
                onPressed: _guardar,
                child: Text(
                  editando ? 'Guardar cambios' : 'Registrar productor',
                  style: Estilo.textoNormal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}