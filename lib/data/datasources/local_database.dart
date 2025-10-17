import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/task_model.dart';

 // Usare Lite por cuestion de velocidad y esperando baja carga de pruebas


class LocalDatabase {
  static final LocalDatabase instance = LocalDatabase._init();
  static Database? _database;

  LocalDatabase._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('tasks.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    const idType = 'INTEGER PRIMARY KEY AUTOINCREMENT';
    const textType = 'TEXT NOT NULL';
    const intType = 'INTEGER NOT NULL';

    await db.execute('''
      CREATE TABLE tasks (
        id $idType,
        title $textType,
        isCompleted $intType,
        createdAt $textType,
        updatedAt TEXT
      )
    ''');
  }

  // CREATE - Crear tarea
  Future<TaskModel> createTask(TaskModel task) async {
    try {
      final db = await database;
      final id = await db.insert('tasks', task.toMap());
      return task.copyWith(id: id);
    } catch (e) {
      throw Exception('Error al crear la tarea: $e');
    }
  }

  // READ - Leer todas las tareas
  Future<List<TaskModel>> getAllTasks() async {
    try {
      final db = await database;
      const orderBy = 'createdAt DESC';
      final result = await db.query('tasks', orderBy: orderBy);
      return result.map((json) => TaskModel.fromMap(json)).toList();
    } catch (e) {
      throw Exception('Error al obtener las tareas: $e');
    }
  }

  // READ - Leer una tarea por ID
  Future<TaskModel?> getTaskById(int id) async {
    try {
      final db = await database;
      final maps = await db.query(
        'tasks',
        where: 'id = ?',
        whereArgs: [id],
      );

      if (maps.isNotEmpty) {
        return TaskModel.fromMap(maps.first);
      }
      return null;
    } catch (e) {
      throw Exception('Error al obtener la tarea: $e');
    }
  }

  // UPDATE - Actualizar tarea
  Future<int> updateTask(TaskModel task) async {
    try {
      final db = await database;
      return await db.update(
        'tasks',
        task.toMap(),
        where: 'id = ?',
        whereArgs: [task.id],
      );
    } catch (e) {
      throw Exception('Error al actualizar la tarea: $e');
    }
  }

  // DELETE - Eliminar tarea
  Future<int> deleteTask(int id) async {
    try {
      final db = await database;
      return await db.delete(
        'tasks',
        where: 'id = ?',
        whereArgs: [id],
      );
    } catch (e) {
      throw Exception('Error al eliminar la tarea: $e');
    }
  }

  // DELETE ALL - Eliminar todas las tareas
  Future<int> deleteAllTasks() async {
    try {
      final db = await database;
      return await db.delete('tasks');
    } catch (e) {
      throw Exception('Error al eliminar todas las tareas: $e');
    }
  }

  // Cerrar base de datos
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}