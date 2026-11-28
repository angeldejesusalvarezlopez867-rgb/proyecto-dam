import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/sesion.dart';

AppBar appbar(BuildContext context, String title) {
  return AppBar(
    backgroundColor: Estilo.colorVerdeFuerte,
    foregroundColor: Estilo.colorBlancoSuave,
    title: Text(title),
    actions: [
      IconButton(
        icon: const Icon(Icons.person),
        onPressed: () {
          if (Sesion.esProductor) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Sesión iniciada como ${Sesion.usuarioActual}'),
              ),
            );
            return;
          }
          if (ModalRoute.of(context)?.settings.name != '/login') {
            Navigator.pushNamed(context, '/login');
          }
        },
      ),
    ],
  );
}

