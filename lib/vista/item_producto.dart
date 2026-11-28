//import 'dart:io';

import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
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

  void _mostrarDetalle(BuildContext context) {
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
                'Precio: \$${producto.precio.toStringAsFixed(2)} / ${producto.unidadMedida}',
                style: Estilo.textoChico.copyWith(
                  color: Estilo.colorBlancoSuave,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                'Stock: ${producto.stock} · ${(producto.estatus ?? false) ? 'Disponible' : 'No disponible'}',
                style: Estilo.textoChico.copyWith(
                  color: Estilo.colorBlancoSuave,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final esProductor = Sesion.esProductor;

    final subtituloLines = [
      producto.descripcion,
      '\$${producto.precio.toStringAsFixed(2)} / ${producto.unidadMedida} · Stock: ${producto.stock}',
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
        onTap: () => _mostrarDetalle(context),
        leading: CircleAvatar(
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