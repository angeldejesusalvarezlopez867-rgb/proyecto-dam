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
}