import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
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
  Future<void> _abrirFormulario({Producto? producto}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormProducto(productoEditar: producto),
      ),
    );

    if (resultado != null && mounted) {
      setState(() {});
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
            onPressed: () {
              Producto.eliminar(p.id);
              Navigator.pop(ctx);
              setState(() {});
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productos = Producto.todos()
        .where((p) => p.categoria == widget.c.nombre)
        .toList();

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
            child: productos.isEmpty
                ? Center(
                    child: Text(
                      'No hay productos en esta sección',
                      style: Estilo.textoChico,
                    ),
                  )
                : ListView.builder(
                    itemCount: productos.length,
                    itemBuilder: (context, index) {
                      final p = productos[index];
                      return ItemProducto(
                        producto: p,
                        onRefrescar: () => setState(() {}),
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