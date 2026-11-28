import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/bd.dart';
import 'package:proyecto_dam/modelo/productor.dart';
import 'package:proyecto_dam/vista/form_productor.dart';

class ViewProductores extends StatefulWidget {
  const ViewProductores({super.key});

  @override
  State<ViewProductores> createState() => _ViewProductoresState();
}

class _ViewProductoresState extends State<ViewProductores> {
  List<Usuario> _productores = [];

  @override
  void initState() {
    super.initState();
    _cargarProductores();
  }

  Future<void> _cargarProductores() async {
    final db = await BD.conexion();
    final lista = await Usuario.all(db);
    if (mounted) {
      setState(() {
        _productores = lista;
      });
    }
  }

  Future<void> _abrirFormulario({Usuario? productor}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormProductor(productorEditar: productor),
      ),
    );

    if (resultado is Usuario && mounted) {
      final db = await BD.conexion();
      if (productor == null) {
        await resultado.registra(db);
      } else {
        await resultado.modifica(db);
      }
      await _cargarProductores();
    }
  }

  void _confirmarEliminar(Usuario u) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar productor'),
        content: Text('¿Deseas eliminar a "${u.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () async {
              final db = await BD.conexion();
              await u.eliminar(db);
              if (ctx.mounted) {
                Navigator.pop(ctx);
              }
              await _cargarProductores();
            },
            child: const Text('Eliminar', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Productores',
              style: Estilo.textoTitulo.copyWith(
                color: Estilo.colorAmarilloMostaza,
              ),
            ),
          ),
          Expanded(
            child: _productores.isEmpty
                ? Center(
                    child: Text(
                      'No hay productores registrados',
                      style: Estilo.textoChico,
                    ),
                  )
                : ListView.builder(
                    itemCount: _productores.length,
                    itemBuilder: (context, index) {
                      final u = _productores[index];
                      return Card(
                        margin: const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        color: Estilo.colorMarronRojizo,
                        child: ListTile(
                          title: Text(
                            '${u.nombre} ${u.a_paterno}',
                            style: Estilo.textoNormal,
                          ),
                          subtitle: Text(
                            '${u.municipio} · ${u.correo}\nTel: ${u.no_telefono}',
                            style: Estilo.textoChico,
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.white),
                                onPressed: () =>
                                    _abrirFormulario(productor: u),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () => _confirmarEliminar(u),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Estilo.colorVerdeFuerte,
        foregroundColor: Estilo.colorBlancoSuave,
        onPressed: () => _abrirFormulario(),
        child: const Icon(Icons.add),
      ),
    );
  }
}