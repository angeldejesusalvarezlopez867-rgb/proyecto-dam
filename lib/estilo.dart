import 'package:flutter/material.dart';

class Estilo {
  // Definición de colores basados en la guia de estilo
  static final colorLilaClasico = Color(0xFFC8A2C8);
  static final colorVerdeFuerte = Color(0xFF327F26);
  static final colorVerdeLima = Color(0xFF6FBF1F);
  static final colorMarronRojizo = Color(0xFF591B2B);
  static final colorAmarilloMostaza = Color(0xFFF2AE2E);
  static final colorBlancoSuave = Color(0xFFF6F3F5);
  static final colorLilaSuave = Color(0xFFE8DBE7);
  static final colorBlanco = Color(0xFFFFFFFF);
  static final colorRojoError = Color(0xFFB3261E);
  
  // Este color se utilizará al 40 % detrás del menú lateral
  static final colorNegroTransparenteMenu = Color(0x66000000);
  // Este color se utilizará al 45 % detrás del diálogo, para oscurecer la pantalla.
  static final colorNegroTransparentePantalla = Color(0x66000000);

  static final TextStyle textoTitulo = TextStyle(
    fontSize: 30,
    // fontFamily: 'Tipografia', // descomentar una vez descargada y puesta la Tipografia...
  );

  static final TextStyle textoNormal = TextStyle(
    fontSize: 20,
    color: colorBlancoSuave,
     fontFamily: 'RobotoFlex',
     fontWeight: FontWeight.bold
  );

  static final TextStyle textoChico = TextStyle(
    fontSize: 16,
    color: colorBlancoSuave.withAlpha(200),
    fontFamily: 'RobotoFlex',
  );

  static final TextStyle textoPrecio = TextStyle(
    fontSize: 18,
    color: colorAmarilloMostaza,
     fontFamily: 'RobotoFlex',
  );

  static final ButtonStyle estiloBoton = ButtonStyle(
    iconSize: WidgetStatePropertyAll(30),
    iconColor: WidgetStatePropertyAll(colorBlancoSuave),
    backgroundColor: WidgetStatePropertyAll(colorVerdeLima),
  );

   static final List<Color> coloresCategorias = [
    colorLilaClasico,
    colorVerdeLima,
    colorAmarilloMostaza,
    colorBlancoSuave,
  ];

  static Color colorCategoria(int id) {
    return coloresCategorias[id % coloresCategorias.length];
  }
}
