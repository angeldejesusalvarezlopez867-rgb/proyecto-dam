import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';

class Seguridad {
  static String generaSalt() {
    Random aleatorio = Random.secure();
    List<int> bytes = List<int>.generate(16, (_) => aleatorio.nextInt(256));
    return base64UrlEncode(bytes);
  }

  static String hash(String password, String salt) {
    return sha256.convert(utf8.encode(salt + password)).toString();
  }

  //formato que se guarda: "sal:hash"
  static String crearCredencial(String password) {
    final salt = generaSalt();
    return '$salt:${hash(password, salt)}';
  }

  //recalcula el hash de la contraseña escrita y lo compara con el guardado
  static bool verificar(String password, String credencial) {
    final partes = credencial.split(':');
    if (partes.length != 2) return false;
    final calculado = hash(password, partes[0]);
    return _igualesSeguro(calculado, partes[1]);
  }

  static bool _igualesSeguro(String a, String b) {
    if (a.length != b.length) return false;
    var diferencia = 0;
    for (var i = 0; i < a.length; i++) {
      diferencia |= a.codeUnitAt(i) ^ b.codeUnitAt(i);
    }
    return diferencia == 0;
  }
}