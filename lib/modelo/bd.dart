import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

class BD {
  static Future<Database> conexion() async {
    //Obtener la ruta de las bd's en el sistema operativo
    var databasesPath = await getDatabasesPath();
    String path = join(databasesPath, 'mercadita.db');
    //await deleteDatabase(path);
   

    // abrir la bd
    Database database = await openDatabase(
      path,
      version: 1,
      onConfigure: (Database db) async {
        await db.execute('PRAGMA foreign_keys = ON');
      },
      onCreate: (Database db, int version) async {
        await db.execute(
          '''
            CREATE TABLE usuario (
              id INTEGER PRIMARY KEY,
              nombre TEXT NOT NULL,
              a_paterno TEXT NOT NULL,
              a_materno TEXT NOT NULL,
              no_telefono TEXT NOT NULL UNIQUE,
              direccion TEXT NOT NULL,
              municipio TEXT NOT NULL,
              estatus INTEGER,
              correo TEXT NOT NULL UNIQUE,
              password TEXT NOT NULL,
              rol TEXT  CHECK (rol IN ('Admin', 'Productor', 'Visualizador')),
              latitud REAL,
              longitud REAL
            )
          '''
        );

        await db.execute(
          '''
            CREATE TABLE categoria(
              id INTEGER PRIMARY KEY,
              nombre TEXT NOT NULL,
              descripcion TEXT NOT NULL
            )
          '''
        );

        await db.execute(
          '''
            CREATE TABLE negocio(
              id INTEGER PRIMARY KEY,
              nombre TEXT,
              descripcion TEXT,
              direccion TEXT,
              estatus INTEGER,
              id_usuario INTEGER UNIQUE              
            )
          '''
        );

        await db.execute(
          '''
            CREATE TABLE producto(
              id INTEGER PRIMARY KEY,
              nombre TEXT NOT NULL,
              descripcion TEXT NOT NULL,
              precio REAL NOT NULL,
              u_medida TEXT NOT NULL CHECK (u_medida IN ('ml', 'l','g','kg', 'pz')),
              estatus INTEGER,
              stock INTEGER NOT NULL,
              id_categoria INTEGER,
              id_negocio INTEGER
            )
          '''
        );

      },
    );

    return database;
  }
}
