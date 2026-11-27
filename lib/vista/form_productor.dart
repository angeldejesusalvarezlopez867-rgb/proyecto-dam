import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/productor.dart';
import 'package:proyecto_dam/sensores.dart';
import 'package:proyecto_dam/vista/appbar.dart';

class FormProductor extends StatefulWidget {
  final Productor? productorEditar;

  const FormProductor({super.key, this.productorEditar});

  @override
  State<FormProductor> createState() => _FormProductorState();
}

class _FormProductorState extends State<FormProductor> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _nombreCtrl;
  late final TextEditingController _especialidadCtrl;
  late final TextEditingController _municipioCtrl;
  late final TextEditingController _telefonoCtrl;

  double? _latitud;
  double? _longitud;
  bool _cargandoUbicacion = false;

  @override
  void initState() {
    super.initState();
    final p = widget.productorEditar;
    _nombreCtrl = TextEditingController(text: p?.nombre ?? '');
    _especialidadCtrl = TextEditingController(text: p?.especialidad ?? '');
    _municipioCtrl = TextEditingController(text: p?.municipio ?? '');
    _telefonoCtrl = TextEditingController(text: p?.telefono ?? '');
    _latitud = p?.latitud;
    _longitud = p?.longitud;
  }

  @override
  void dispose() {
    _nombreCtrl.dispose();
    _especialidadCtrl.dispose();
    _municipioCtrl.dispose();
    _telefonoCtrl.dispose();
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
      final actualizado = Productor(
        id: widget.productorEditar!.id,
        nombre: _nombreCtrl.text.trim(),
        especialidad: _especialidadCtrl.text.trim(),
        municipio: _municipioCtrl.text.trim(),
        telefono: _telefonoCtrl.text.trim(),
        latitud: _latitud,
        longitud: _longitud,
      );
      Productor.actualizar(actualizado);
      Navigator.pop(context, actualizado);
    } else {
      Productor.crear(
        nombre: _nombreCtrl.text.trim(),
        especialidad: _especialidadCtrl.text.trim(),
        municipio: _municipioCtrl.text.trim(),
        telefono: _telefonoCtrl.text.trim(),
        latitud: _latitud,
        longitud: _longitud,
      );
      Navigator.pop(context, true);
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
                decoration: _decoracion('Nombre o cooperativa'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _especialidadCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Especialidad'),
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
                controller: _telefonoCtrl,
                keyboardType: TextInputType.phone,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Teléfono'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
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