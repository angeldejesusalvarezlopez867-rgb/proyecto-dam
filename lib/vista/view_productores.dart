import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/productor.dart';
import 'package:proyecto_dam/vista/form_productor.dart';

class ViewProductores extends StatefulWidget {
  const ViewProductores({super.key});

  @override
  State<ViewProductores> createState() => _ViewProductoresState();
}

class _ViewProductoresState extends State<ViewProductores> {
  final List<Usuario> _productores = [];

  Future<void> _abrirFormulario({Usuario? productor}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormProductor(productorEditar: productor),
      ),
    );

    if (resultado is Usuario && mounted) {
      setState(() {
        if (productor == null) {
          _productores.add(resultado);
        } else {
          final idx = _productores.indexWhere((item) => item.id == resultado.id);
          if (idx != -1) {
            _productores[idx] = resultado;
          }
        }
      });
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
            onPressed: () {
              setState(() {
                _productores.remove(u);
              });
              Navigator.pop(ctx);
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
      body: _productores.isEmpty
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
                  margin:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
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
                          onPressed: () => _abrirFormulario(productor: u),
                        ),
                        IconButton(
                          icon:
                              const Icon(Icons.delete, color: Colors.redAccent),
                          onPressed: () => _confirmarEliminar(u),
                        ),
                      ],
                    ),
                  ),
                );
              },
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