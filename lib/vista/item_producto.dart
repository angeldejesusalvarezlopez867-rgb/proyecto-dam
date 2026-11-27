import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/productor.dart';
import 'package:proyecto_dam/modelo/producto.dart';
import 'package:proyecto_dam/modelo/sesion.dart';

class ItemProducto extends StatelessWidget {
  final Producto producto;
  final VoidCallback? onRefrescar;
  final VoidCallback? onEditar;
  final VoidCallback? onEliminar;

  const ItemProducto({
    super.key,
    required this.producto,
    this.onRefrescar,
    this.onEditar,
    this.onEliminar,
  });

  Productor? _buscarProductor() {
    for (final pr in Productor.todos()) {
      if (pr.nombre.trim().toLowerCase() ==
          producto.productor.trim().toLowerCase()) {
        return pr;
      }
    }
    return null;
  }

  void _mostrarDetalle(BuildContext context, Productor? productorMatch) {
    final tieneFoto =
        producto.fotoPath != null && File(producto.fotoPath!).existsSync();
    final tieneGps = productorMatch != null &&
        productorMatch.latitud != null &&
        productorMatch.longitud != null;
    final gpsTexto = tieneGps
        ? '${productorMatch.latitud!.toStringAsFixed(6)}, ${productorMatch.longitud!.toStringAsFixed(6)}'
        : 'Sin ubicación GPS registrada';

    showModalBottomSheet(
      context: context,
      backgroundColor: Estilo.colorMarronRojizo,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (tieneFoto) ...[
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.file(
                    File(producto.fotoPath!),
                    height: 150,
                    width: double.infinity,
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 12),
              ],
              Text(
                producto.nombre,
                style: Estilo.textoTitulo.copyWith(
                  color: Estilo.colorAmarilloMostaza,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                producto.descripcion,
                style: Estilo.textoNormal.copyWith(
                  color: Estilo.colorBlancoSuave,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Precio: \$${producto.precio.toStringAsFixed(2)} / ${producto.unidadMedida} · Municipio: ${producto.municipio}',
                style: Estilo.textoChico.copyWith(
                  color: Estilo.colorBlancoSuave,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Productor: ${producto.productor}',
                style: Estilo.textoChico.copyWith(
                  color: Estilo.colorBlancoSuave,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'GPS: $gpsTexto',
                style: Estilo.textoChico.copyWith(
                  color: Estilo.colorBlancoSuave,
                ),
              ),
              if (tieneGps) ...[
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Estilo.colorAmarilloMostaza,
                    side: BorderSide(color: Estilo.colorAmarilloMostaza),
                  ),
                  onPressed: () {
                    Clipboard.setData(ClipboardData(text: gpsTexto));
                    Navigator.pop(ctx);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Coordenadas copiadas: $gpsTexto'),
                        backgroundColor: Estilo.colorVerdeFuerte,
                      ),
                    );
                  },
                  icon: const Icon(Icons.copy),
                  label: const Text('Copiar coordenadas GPS'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final esProductor = Sesion.esProductor;
    final tieneFoto =
        producto.fotoPath != null && File(producto.fotoPath!).existsSync();
    final productorMatch = _buscarProductor();
    final tieneGps = productorMatch != null &&
        productorMatch.latitud != null &&
        productorMatch.longitud != null;

    final subtituloLines = [
      producto.descripcion,
      '\$${producto.precio.toStringAsFixed(2)} / ${producto.unidadMedida} · ${producto.productor}',
      if (tieneGps)
        'GPS: ${productorMatch.latitud!.toStringAsFixed(5)}, ${productorMatch.longitud!.toStringAsFixed(5)}',
    ].join('\n');

    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      color: Estilo.colorMarronRojizo,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
        side: BorderSide(color: Estilo.colorAmarilloMostaza, width: 1),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(12),
        onTap: () => _mostrarDetalle(context, productorMatch),
        leading: tieneFoto
            ? ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(
                  File(producto.fotoPath!),
                  width: 56,
                  height: 56,
                  fit: BoxFit.cover,
                ),
              )
            : CircleAvatar(
                backgroundColor: Estilo.colorVerdeFuerte,
                foregroundColor: Estilo.colorAmarilloMostaza,
                child: const Icon(Icons.shopping_bag),
              ),
        title: Text(producto.nombre, style: Estilo.textoNormal),
        subtitle: Text(subtituloLines, style: Estilo.textoChico),
        trailing: esProductor
            ? Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    icon: const Icon(Icons.edit, color: Colors.white),
                    onPressed: onEditar,
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: onEliminar,
                  ),
                ],
              )
            : const Icon(Icons.chevron_right, color: Colors.white70),
      ),
    );
  }
}