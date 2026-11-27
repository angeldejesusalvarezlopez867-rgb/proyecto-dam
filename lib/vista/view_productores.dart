import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/productor.dart';
import 'package:proyecto_dam/modelo/sesion.dart';
import 'package:proyecto_dam/vista/form_productor.dart';

class ViewProductores extends StatefulWidget {
  const ViewProductores({super.key});

  @override
  State<ViewProductores> createState() => _ViewProductoresState();
}

class _ViewProductoresState extends State<ViewProductores> {
  Future<void> _abrirFormulario({Productor? productor}) async {
    final resultado = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => FormProductor(productorEditar: productor),
      ),
    );

    if (resultado != null && mounted) {
      setState(() {});
    }
  }

  void _confirmarEliminar(Productor p) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Eliminar productor'),
        content: Text('¿Deseas eliminar a "${p.nombre}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () {
              Productor.eliminar(p.id);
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
    final productores = Productor.todos();
    final esProductor = Sesion.esProductor;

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
            child: ListView.builder(
              itemCount: productores.length,
              itemBuilder: (context, index) {
                final p = productores[index];
                final tieneCoords = p.latitud != null && p.longitud != null;

                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  color: Estilo.colorMarronRojizo,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                    side: BorderSide(color: Estilo.colorAmarilloMostaza, width: 1),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(
                      backgroundColor: Estilo.colorVerdeFuerte,
                      foregroundColor: Estilo.colorAmarilloMostaza,
                      child: const Icon(Icons.agriculture),
                    ),
                    title: Text(p.nombre, style: Estilo.textoNormal),
                    subtitle: Text(
                      '${p.especialidad} · ${p.municipio}\nTel: ${p.telefono}'
                      '${tieneCoords ? '\nGPS: ${p.latitud!.toStringAsFixed(5)}, ${p.longitud!.toStringAsFixed(5)}' : ''}',
                      style: Estilo.textoChico,
                    ),
                    isThreeLine: true,
                    trailing: esProductor
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.edit, color: Colors.white),
                                onPressed: () => _abrirFormulario(productor: p),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.redAccent,
                                ),
                                onPressed: () => _confirmarEliminar(p),
                              ),
                            ],
                          )
                        : null,
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: esProductor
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