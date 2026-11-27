import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/vista/appbar.dart';

class ViewAcercaDe extends StatelessWidget {
  const ViewAcercaDe({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Estilo.colorMarronRojizo,
      appBar: appbar(context, 'Acerca de'),
      body: _body(),
    );
  }

  Widget _body() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "La Mercadita",
            style: Estilo.textoTitulo.copyWith(
              color: Estilo.colorAmarilloMostaza,
            ),
          ),
          SizedBox(height: 20),
          Text(
            "Marketplace comunitario del barrio María Auxiliadora, en San Cristóbal de las Casas, Chiapas.",
            style: Estilo.textoNormal,
          ),
          SizedBox(height: 15),
          Text(
            "Su objetivo es dar visibilidad digital a las artesanías, textiles, frutas, verduras y productos regionales de artesanos y pequeños productores de Chiapas.",
            style: Estilo.textoChico,
          ),
        ],
      ),
    );
  }
}