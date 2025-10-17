import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';
import '../datasources/local_database.dart';
import '../models/task_model.dart';

class TaskRepositoryImpl implements TaskRepository {
  final LocalDatabase _localDatabase;

  TaskRepositoryImpl(this._localDatabase);

  @override
  Future<Task> createTask(Task task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      final createdTask = await _localDatabase.createTask(taskModel);
      return createdTask.toEntity();
    } catch (e) {
      throw Exception('Error en el repositorio al crear tarea: $e');
    }
  }

  @override
  Future<void> deleteTask(int id) async {
    try {
      await _localDatabase.deleteTask(id);
    } catch (e) {
      throw Exception('Error en el repositorio al eliminar tarea: $e');
    }
  }

  @override
  Future<void> deleteAllTasks() async {
    try {
      await _localDatabase.deleteAllTasks();
    } catch (e) {
      throw Exception('Error en el repositorio al eliminar todas las tareas: $e');
    }
  }

  @override
  Future<List<Task>> getAllTasks() async {
    try {
      final taskModels = await _localDatabase.getAllTasks();
      return taskModels.map((model) => model.toEntity()).toList();
    } catch (e) {
      throw Exception('Error en el repositorio al obtener tareas: $e');
    }
  }

  @override
  Future<Task?> getTaskById(int id) async {
    try {
      final taskModel = await _localDatabase.getTaskById(id);
      return taskModel?.toEntity();
    } catch (e) {
      throw Exception('Error en el repositorio al obtener tarea: $e');
    }
  }

  @override
  Future<void> updateTask(Task task) async {
    try {
      final taskModel = TaskModel.fromEntity(task);
      await _localDatabase.updateTask(taskModel);
    } catch (e) {
      throw Exception('Error en el repositorio al actualizar tarea: $e');
    }
  }
}