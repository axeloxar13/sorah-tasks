import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

import '../models/task.dart';

class DatabaseService {
  static final DatabaseService instance = DatabaseService._init();

  static Database? _database;

  DatabaseService._init();

  Future<Database> get database async {
    if (_database != null) return _database!;

    _database = await _initDB('sorah_tasks.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE tasks (
        id TEXT PRIMARY KEY,
        titulo TEXT NOT NULL,
        descripcion TEXT NOT NULL,
        completado INTEGER NOT NULL,
        fechaCreacion TEXT NOT NULL
      )
    ''');
  }

  Future<void> insertarTarea(Task tarea) async {
    final db = await database;
    await db.insert(
      'tasks',
      tarea.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Task>> obtenerTareas() async {
    final db = await database;

    final filas = await db.query(
      'tasks',
      orderBy: 'fechaCreacion DESC',
    );

    return filas.map((fila) => Task.fromMap(fila)).toList();
  }

  Future<void> actualizarTarea(Task tarea) async {
    final db = await database;
    await db.update(
      'tasks',
      tarea.toMap(),
      where: 'id = ?',
      whereArgs: [tarea.id],
    );
  }

  Future<void> eliminarTarea(String id) async {
    final db = await database;
    await db.delete(
      'tasks',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}