import 'package:sqflite/sqflite.dart';

class Producto {
  int id;
  String nombre;
  String descripcion;
  double precio;
  String unidadMedida;
  bool? estatus;
  int stock;
  int? idCategoria;
  int? idNegocio;

  Producto({
    required this.id,
    required this.nombre,
    required this.descripcion,
    required this.precio,
    required this.unidadMedida,
    this.estatus,
    required this.stock,
    this.idCategoria,
    this.idNegocio,
  });

 static Producto fromMap(Map<String, Object?> map) {
    return Producto(
      id: map['id'] as int,
      nombre: map['nombre'] as String,
      descripcion: map['descripcion'] as String,
      precio: (map['precio'] as num).toDouble(),
      unidadMedida: map['u_medida'] as String,
      estatus: map['estatus'] != null ? (map['estatus'] as int) == 1 : null,
      stock: map['stock'] as int,
      idCategoria:map['id_categoria'] != null ? map['id_categoria'] as int : null,
      idNegocio: map['id_negocio'] != null ? map['id_negocio'] as int : null,
    );
  }

  static Future<List<Producto>> all(Database db) async {
    List<Map<String, Object?>> filas = await db.query('producto');
    //Convertir cada fila de la tabla producto en
    //un objeto de tipo Producto
    List<Producto> productos = List.generate(filas.length, (index) {
      return Producto.fromMap(filas[index]);
    });
    return productos;
  }

  Future<bool> registra(Database db) async {
    id = await db.insert('producto', {
      'nombre': nombre,
      'descripcion': descripcion,
      'precio': precio,
      'u_medida': unidadMedida,
      'estatus': estatus == null ? null : (estatus! ? 1 : 0),
      'stock': stock,
      'id_categoria': idCategoria,
      'id_negocio': idNegocio,
    });
    return true;
  }

  Future<bool> modifica(Database db) async {
    await db.update(
      'producto',
      {
        'nombre': nombre,
        'descripcion': descripcion,
        'precio': precio,
        'u_medida': unidadMedida,
        'estatus': estatus == null ? null : (estatus! ? 1 : 0),
        'stock': stock,
        'id_categoria': idCategoria,
        'id_negocio': idNegocio,
      },
      where: 'id = ?',
      whereArgs: [id],
    );
    return true;
  }

  Future<bool> eliminar(Database db) async {
    await db.delete('producto', where: 'id = ?', whereArgs: [id]);
    return true;
  }
}
