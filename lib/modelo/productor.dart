import 'package:sqflite/sqflite.dart';

class Usuario {
  int id;
  String nombre;
  String a_paterno;
  String a_materno;
  String no_telefono;
  String direccion;
  String municipio;
  bool? estatus;
  String correo;
  String password;
  String? rol;
  double? latitud;
  double? longitud;

  Usuario({
    required this.id,
    required this.nombre,
    required this.a_paterno,
    required this.a_materno,
    required this.no_telefono,
    required this.direccion,
    required this.municipio,
    this.estatus,
    required this.correo,
    required this.password,
    this.rol,
    this.latitud,
    this.longitud,
  });

  set especialidad(String value) {}

  static Usuario fromMap(Map<String, Object?> map) {
    return Usuario(
      id: map['id'] as int,
      nombre: map['nombre'] as String,
      a_paterno: map['a_paterno'] as String,
      a_materno: map['a_materno'] as String,
      no_telefono: map['no_telefono'] as String,
      direccion: map['direccion'] as String,
      municipio: map['municipio'] as String,
      estatus: map['estatus'] != null ? (map['estatus'] as int) == 1 : null,
      correo: map['correo'] as String,
      password: map['password'] as String,
      rol: map['rol'] != null ? (map['rol']as String) : null,
      latitud: map['latitud'] != null ? (map['latitud'] as num).toDouble() : null,
      longitud:
          map['longitud'] != null ? (map['longitud'] as num).toDouble() : null,
    );
  }

  static Future<List<Usuario>> all(Database db) async {
    final filas = await db.query('usuario');
    return List.generate(filas.length, (index) {
      return Usuario.fromMap(filas[index]);
    });
  }

  Future<bool> registra(Database db) async {
    id = await db.insert('usuario', {
      'nombre': nombre,
      'a_paterno': a_paterno,
      'a_materno': a_materno,
      'no_telefono': no_telefono,
      'direccion': direccion,
      'municipio': municipio,
      'estatus': estatus == null ? null : (estatus! ? 1 : 0),
      'correo': correo,
      'password': password,
      'rol': rol,
      'latitud': latitud,
      'longitud': longitud,
    });
    return true;
  }

  Future<bool> modifica(Database db) async {
    await db.update(
      'usuario',
      {
        'nombre': nombre,
        'a_paterno': a_paterno,
        'a_materno': a_materno,
        'no_telefono': no_telefono,
        'direccion': direccion,
        'municipio': municipio,
        'estatus': estatus == null ? null : (estatus! ? 1 : 0),
        'correo': correo,
        'password': password,
        'rol': rol,
        'latitud': latitud,
        'longitud': longitud,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
    return true;
  }

  Future<bool> eliminar(Database db) async {
    await db.delete('usuario', where: 'id = ?', whereArgs: [id]);
    return true;
  }
}