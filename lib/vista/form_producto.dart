import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/producto.dart';
import 'package:proyecto_dam/sensores.dart';
import 'package:proyecto_dam/vista/appbar.dart';

class FormProducto extends StatefulWidget {
  final Producto? productoEditar;

  const FormProducto({super.key, this.productoEditar});

  @override
  State<FormProducto> createState() => _FormProductoState();
}

class _FormProductoState extends State<FormProducto> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _categoriaCtrl;
  late final TextEditingController _nombreCtrl;
  late final TextEditingController _descripcionCtrl;
  late final TextEditingController _precioCtrl;
  late final TextEditingController _unidadCtrl;
  late final TextEditingController _productorCtrl;
  late final TextEditingController _municipioCtrl;

  bool _destacado = false;
  String? _fotoPath;

  @override
  void initState() {
    super.initState();
    final p = widget.productoEditar;
    _categoriaCtrl = TextEditingController(text: p?.categoria ?? '');
    _nombreCtrl = TextEditingController(text: p?.nombre ?? '');
    _descripcionCtrl = TextEditingController(text: p?.descripcion ?? '');
    _precioCtrl = TextEditingController(
      text: p != null ? p.precio.toStringAsFixed(2) : '',
    );
    _unidadCtrl = TextEditingController(text: p?.unidadMedida ?? 'pieza');
    _productorCtrl = TextEditingController(text: p?.productor ?? '');
    _municipioCtrl = TextEditingController(text: p?.municipio ?? '');
    _destacado = p?.destacado ?? false;
    _fotoPath = p?.fotoPath;
  }

  @override
  void dispose() {
    _categoriaCtrl.dispose();
    _nombreCtrl.dispose();
    _descripcionCtrl.dispose();
    _precioCtrl.dispose();
    _unidadCtrl.dispose();
    _productorCtrl.dispose();
    _municipioCtrl.dispose();
    super.dispose();
  }

  Future<void> _tomarFoto(ImageSource origen) async {
    try {
      final XFile? archivo = await SensoresProductor.seleccionarFoto(origen);
      if (archivo != null && mounted) {
        setState(() => _fotoPath = archivo.path);
      }
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Error al obtener imagen: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  void _guardar() {
    if (!_formKey.currentState!.validate()) return;

    final precio = double.tryParse(_precioCtrl.text.trim()) ?? 0.0;
    final unidad =
        _unidadCtrl.text.trim().isEmpty ? 'pieza' : _unidadCtrl.text.trim();
    final editando = widget.productoEditar != null;

    if (editando) {
      final actual = widget.productoEditar!;
      final actualizado = Producto(
        id: actual.id,
        idCategoria: actual.idCategoria,
        categoria: _categoriaCtrl.text.trim(),
        nombre: _nombreCtrl.text.trim(),
        descripcion: _descripcionCtrl.text.trim(),
        precio: precio,
        unidadMedida: unidad,
        productor: _productorCtrl.text.trim(),
        municipio: _municipioCtrl.text.trim(),
        destacado: _destacado,
        fotoPath: _fotoPath,
      );
      Producto.actualizar(actualizado);
      Navigator.pop(context, actualizado);
    } else {
      Producto.crear(
        categoria: _categoriaCtrl.text.trim(),
        nombre: _nombreCtrl.text.trim(),
        descripcion: _descripcionCtrl.text.trim(),
        precio: precio,
        unidadMedida: unidad,
        productor: _productorCtrl.text.trim(),
        municipio: _municipioCtrl.text.trim(),
        destacado: _destacado,
        fotoPath: _fotoPath,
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
    final editando = widget.productoEditar != null;
    final tieneFoto = _fotoPath != null && File(_fotoPath!).existsSync();

    return Scaffold(
      backgroundColor: Estilo.colorMarronRojizo,
      appBar: appbar(context, editando ? 'Editar Producto' : 'Nuevo Producto'),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _categoriaCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Categoría'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _nombreCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Nombre del producto'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _descripcionCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Descripción'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _precioCtrl,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Precio (MXN)'),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Campo obligatorio' : null,
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _unidadCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Unidad de medida (pieza, kg...)'),
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: _productorCtrl,
                style: TextStyle(color: Estilo.colorBlancoSuave),
                decoration: _decoracion('Productor o taller'),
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
              const SizedBox(height: 10),
              SwitchListTile(
                title: Text(
                  'Producto destacado',
                  style: TextStyle(color: Estilo.colorBlancoSuave),
                ),
                value: _destacado,
                activeThumbColor: Estilo.colorAmarilloMostaza,
                onChanged: (val) => setState(() => _destacado = val),
              ),
              const SizedBox(height: 12),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Estilo.colorBlancoSuave,
                        side: BorderSide(color: Estilo.colorBlancoSuave),
                      ),
                      onPressed: () => _tomarFoto(ImageSource.camera),
                      icon: const Icon(Icons.camera_alt),
                      label: const Text('Cámara'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Estilo.colorBlancoSuave,
                        side: BorderSide(color: Estilo.colorBlancoSuave),
                      ),
                      onPressed: () => _tomarFoto(ImageSource.gallery),
                      icon: const Icon(Icons.photo_library),
                      label: const Text('Galería'),
                    ),
                  ),
                ],
              ),
              if (tieneFoto) ...[
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(_fotoPath!),
                    height: 160,
                    fit: BoxFit.cover,
                  ),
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
                  editando ? 'Guardar cambios' : 'Registrar producto',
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