import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

import '../models/producto.dart';

class DatabaseHelper {
  // Patrón Singleton: única instancia global de DatabaseHelper
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  /// Getter para obtener la conexión activa a la base de datos.
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('inventario.db');
    return _database!;
  }

  /// Abre (o crea si no existe) la base de datos en la ruta nativa del dispositivo.
  Future<Database> _initDB(String filePath) async {
    try {
      final dbPath = await getDatabasesPath();
      final path = join(dbPath, filePath);

      return await openDatabase(path, version: 1, onCreate: _createDB);
    } catch (e) {
      throw Exception('Error al inicializar la base de datos: $e');
    }
  }

  /// Crea automáticamente la tabla productos durante el primer arranque (RF1).
  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE productos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        nombre TEXT NOT NULL,
        descripcion TEXT,
        precio REAL NOT NULL CHECK (precio >= 0),
        cantidad INTEGER NOT NULL CHECK (cantidad >= 0)
      )
    ''');
  }

  /// CREATE (Paso 7): Inserta un producto nuevo y devuelve el ID generado.
  Future<int> insertarProducto(Producto producto) async {
    try {
      final db = await database;
      // Nos aseguramos de no enviar el id al insertar un registro nuevo
      final data = producto.toMap()..remove('id');
      return await db.insert(
        'productos',
        data,
        conflictAlgorithm: ConflictAlgorithm.abort,
      );
    } catch (e) {
      throw Exception('No se pudo guardar el producto: $e');
    }
  }

  /// READ (Paso 8): Consulta todos los productos ordenados alfabéticamente por nombre.
  Future<List<Producto>> obtenerProductos() async {
    try {
      final db = await database;
      final resultados = await db.query(
        'productos',
        orderBy: 'nombre COLLATE NOCASE ASC',
      );
      return resultados.map((mapa) => Producto.fromMap(mapa)).toList();
    } catch (e) {
      throw Exception('No se pudieron consultar los productos: $e');
    }
  }

  /// UPDATE (Paso 9): Actualiza un producto existente por su ID usando whereArgs.
  Future<int> actualizarProducto(Producto producto) async {
    try {
      if (producto.id == null) {
        throw Exception('El producto no tiene un ID válido para actualizar.');
      }
      final db = await database;
      return await db.update(
        'productos',
        producto.toMap(),
        where: 'id = ?',
        whereArgs: [producto.id],
      );
    } catch (e) {
      throw Exception('No se pudo actualizar el producto: $e');
    }
  }

  /// DELETE (Paso 10): Elimina únicamente el registro con el ID indicado usando whereArgs.
  Future<int> eliminarProducto(int id) async {
    try {
      final db = await database;
      return await db.delete('productos', where: 'id = ?', whereArgs: [id]);
    } catch (e) {
      throw Exception('No se pudo eliminar el producto: $e');
    }
  }

  /// Cierra la conexión a la base de datos si está abierta.
  Future<void> close() async {
    final db = _database;
    if (db != null) {
      await db.close();
      _database = null;
    }
  }
}
