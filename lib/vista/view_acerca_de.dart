import 'package:flutter/material.dart';
import 'package:proyecto_dam/vista/appbar.dart';

class ViewAcercaDe extends StatelessWidget {
  const ViewAcercaDe({super.key});

  // Colores del mockup
  static const Color colorFondo = Color(0xFFF7F2F4); // fondo claro
  static const Color colorAcento = Color(0xFF591B2B); // texto e íconos
  static const Color colorCirculo = Color(0xFFC8A2C8); // círculo y mapa
  static const Color colorTarjeta = Color(0xFFEADCE5); // tarjetas

  // Estilos de texto
  static const TextStyle estiloTitulo = TextStyle(
    color: colorAcento,
    fontSize: 24,
    fontWeight: FontWeight.bold,
  );

  static const TextStyle estiloDescripcion = TextStyle(
    color: colorAcento,
    fontSize: 14,
    height: 1.45,
  );

  static const TextStyle estiloSubtitulo = TextStyle(
    color: colorAcento,
    fontSize: 16,
    fontWeight: FontWeight.w600,
  );

  static const TextStyle estiloTextoTarjeta = TextStyle(
    color: colorAcento,
    fontSize: 14,
    height: 1.45,
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colorFondo,
      appBar: appbar(context, 'Acerca de'),
      body: SafeArea(child: _body()),
    );
  }

  Widget _body() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _encabezado(),
          const SizedBox(height: 18),
          _tarjetaUbicacion(),
          const SizedBox(height: 16),
          _tarjetaCorreo(),
        ],
      ),
    );
  }

  // ---------- Logo, nombre y descripción (centrados) ----------
  Widget _encabezado() {
    return Column(
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: const BoxDecoration(
            color: colorCirculo,
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.storefront_outlined,
            size: 46,
            color: colorAcento,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'La Mercadita',
          textAlign: TextAlign.center,
          style: estiloTitulo,
        ),
        const SizedBox(height: 12),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 8),
          child: Text(
            'Marketplace comunitario del barrio María Auxiliadora, en San '
            'Cristóbal de las Casas, Chiapas, que da visibilidad digital a '
            'artesanos y pequeños productores de la región.',
            textAlign: TextAlign.justify,
            style: estiloDescripcion,
          ),
        ),
      ],
    );
  }

  // ---------- Tarjeta de ubicación ----------
  Widget _tarjetaUbicacion() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(Icons.location_on_outlined, color: colorAcento, size: 22),
              SizedBox(width: 8),
              Text('Ubicación', style: estiloSubtitulo),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            height: 140,
            decoration: BoxDecoration(
              color: colorCirculo,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: const Icon(
              Icons.location_on_outlined,
              size: 38,
              color: colorAcento,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Avenida de La Juventud, María Auxiliadora, 29290 '
            'San Cristóbal de las Casas, Chis.',
            style: estiloTextoTarjeta,
          ),
        ],
      ),
    );
  }

  // ---------- Tarjeta de correo ----------
  Widget _tarjetaCorreo() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      decoration: BoxDecoration(
        color: colorTarjeta,
        borderRadius: BorderRadius.circular(18),
      ),
      child: const Row(
        children: [
          Icon(Icons.mail_outline, color: colorAcento, size: 22),
          SizedBox(width: 12),
          Expanded(
            child: Text('lamercadita@gmail.com', style: estiloTextoTarjeta),
          ),
        ],
      ),
    );
  }
}