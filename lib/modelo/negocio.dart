import 'package:sqflite/sqflite.dart';

class Negocio {
  int? id;
  String? nombre;
  String? descripcion;
  String? direccion;
  bool? estatus;
  int? idUsuario;

  Negocio({
    this.id,
    this.nombre,
    this.descripcion,
    this.direccion,
    this.estatus,
    this.idUsuario,
  });

  static Negocio fromMap(Map<String, Object?> map) {
    return Negocio(
      id: map['id'] as int?,
      nombre: map['nombre'] as String?,
      descripcion: map['descripcion'] as String?,
      direccion: map['direccion'] as String?,
      estatus: map['estatus'] != null ? (map['estatus'] as int) == 1 : null,
      idUsuario: map['id_usuario'] as int?,
    );
  }

  static Future<List<Negocio>> all(Database db) async {
    List<Map<String, Object?>> filas = await db.query('negocio');
    //Convertir cada fila de la tabla negocio en
    //un objeto de tipo Negocio
    List<Negocio> negocios = List.generate(filas.length, (index) {
      return Negocio.fromMap(filas[index]);
    });

    return negocios;
  }

  //create
  Future<bool> registra(Database db) async {
    id = await db.insert('negocio', {
      'nombre': nombre,
      'descripcion': descripcion,
      'direccion': direccion,
      'estatus': estatus == null ? null : (estatus! ? 1 : 0),
      'id_usuario': idUsuario,
    });
    return true;
  }

  //update
  Future<bool> modifica(Database db) async {
    await db.update(
      'negocio',
      {
        'nombre': nombre,
        'descripcion': descripcion,
        'direccion': direccion,
        'estatus': estatus == null ? null : (estatus! ? 1 : 0),
        'id_usuario': idUsuario,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
    return true;
  }

  //delete
  Future<bool> borra(Database db) async {
    await db.delete('negocio', where: 'id = ?', whereArgs: [id]);
    return true;
  }
}