import 'package:flutter/material.dart';
import 'package:proyecto_dam/estilo.dart';
import 'package:proyecto_dam/modelo/sesion.dart';
import 'package:proyecto_dam/vista/appbar.dart';

class ViewLogin extends StatefulWidget {
  const ViewLogin({super.key});

  @override
  State<ViewLogin> createState() => _ViewLoginState();
}

class _ViewLoginState extends State<ViewLogin> {
  final _formKey = GlobalKey<FormState>();
  final _usuarioController = TextEditingController();
  final _passwordController = TextEditingController();

  static const Map<String, String> _productores = {
    'angel': '123456',
    'artesano': '123456',
    'productor@mercadita.com': '123456',
  };

  @override
  void dispose() {
    _usuarioController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _entrarProductor() {
    if (!_formKey.currentState!.validate()) return;

    final usuario = _usuarioController.text.trim();
    final password = _passwordController.text.trim();

    if (_productores[usuario] == password) {
      Sesion.iniciarProductor(usuario);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("Sesión de productor iniciada: $usuario"),
          backgroundColor: Estilo.colorVerdeFuerte,
        ),
      );
      Navigator.pop(context, true);
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
       const SnackBar(
       content: Text("Usuario o contraseña de productor incorrectos"),
       backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Estilo.colorLilaClasico,
      appBar: appbar(context, 'Acceso Productores'),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    'assets/icon.png',
                    height: 90,
                    width: 90,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    "La Mercadita",
                    style: Estilo.textoTitulo.copyWith(
                      color: Estilo.colorBlancoSuave,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    "Acceso exclusivo para productores",
                    style: Estilo.textoChico,
                  ),
                  const SizedBox(height: 28),
                  TextFormField(
                    controller: _usuarioController,
                    style: TextStyle(color: Estilo.colorBlancoSuave),
                    decoration: InputDecoration(
                      labelText: 'Usuario o correo',
                      labelStyle: TextStyle(color: Estilo.colorBlancoSuave),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Estilo.colorBlancoSuave),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Estilo.colorVerdeFuerte,
                          width: 2,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Ingresa tu usuario';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 18),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    style: TextStyle(color: Estilo.colorBlancoSuave),
                    decoration: InputDecoration(
                      labelText: 'Contraseña',
                      labelStyle: TextStyle(color: Estilo.colorBlancoSuave),
                      enabledBorder: OutlineInputBorder(
                        borderSide: BorderSide(color: Estilo.colorBlancoSuave),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: BorderSide(
                          color: Estilo.colorVerdeFuerte,
                          width: 2,
                        ),
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Ingresa tu contraseña';
                      }
                      if (value.length < 6) {
                        return 'Mínimo 6 caracteres';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 28),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Estilo.colorVerdeFuerte,
                      foregroundColor: Estilo.colorBlancoSuave,
                      minimumSize: const Size(double.infinity, 50),
                    ),
                    onPressed: _entrarProductor,
                    child: Text('Iniciar sesión', style: Estilo.textoNormal),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}