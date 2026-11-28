import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/bd.dart';
import 'package:proyecto_dam/modelo/categoria.dart';
import 'package:proyecto_dam/modelo/producto.dart';
import 'package:proyecto_dam/modelo/sesion.dart';
import 'package:proyecto_dam/vista/form_producto.dart';
import 'package:proyecto_dam/vista/item_producto.dart';

class ViewCategoria extends StatefulWidget {
  const ViewCategoria({super.key, required this.c});

  final Categoria c;

  @override
  State<ViewCategoria> createState() => _ViewCategoriaState();
}

class _ViewCategoriaState extends State<ViewCategoria> {
  List<Producto> _productos = [];

  @override
  void initState() {
    super.initState();
    _cargarProductos();
  }

  Future<void> _cargarProductos() async {
    final db = await BD.conexion();
    final lista = await Producto.all(db);
    if (mounted) {
      setState(() {
        _productos = lista;
      });
    }
    print('Productos cargados desde BD: ${lista.length}');
  }

  Future<void> _abrirFormulario({Producto? producto}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormProducto(
          productoEditar: producto,
          idCategoria: widget.c.id,
        ),
      ),
    );

    if (resultado is Producto && mounted) {
      print('Guardando producto -> idCategoria: ${resultado.idCategoria}, tab id: ${widget.c.id}');
      final db = await BD.conexion();
      if (producto == null) {
        await resultado.registra(db);
      } else {
        await resultado.modifica(db);
      }
      await _cargarProductos();
    }
  }

  void _confirmarEliminar(Producto p) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar producto'),
        content: Text('¿Deseas eliminar "${p.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              final db = await BD.conexion();
              await p.eliminar(db);
              if (ctx.mounted) {
                Navigator.pop(ctx);
              }
              await _cargarProductos();
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productosFiltrados =
        _productos.where((p) => p.idCategoria == widget.c.id).toList();

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              widget.c.nombre,
              style: Estilo.textoTitulo.copyWith(
                color: Estilo.colorAmarilloMostaza,
              ),
            ),
          ),
          Expanded(
            child: productosFiltrados.isEmpty
                ? Center(
                    child: Text(
                      'No hay productos en esta sección',
                      style: Estilo.textoChico,
                    ),
                  )
                : ListView.builder(
                    itemCount: productosFiltrados.length,
                    itemBuilder: (context, index) {
                      final p = productosFiltrados[index];
                      return ItemProducto(
                        producto: p,
                        onRefrescar: _cargarProductos,
                        onEditar: () => _abrirFormulario(producto: p),
                        onEliminar: () => _confirmarEliminar(p),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: Sesion.esProductor
          ? FloatingActionButton(
              backgroundColor: Estilo.colorVerdeFuerte,
              foregroundColor: Estilo.colorBlancoSuave,
              onPressed: () => _abrirFormulario(),
              child: const Icon(Icons.add),
            )
          : null,
    );
  }
}