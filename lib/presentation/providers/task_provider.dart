import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/local_database.dart';
import '../../data/repositories/task_repository_impl.dart';
import '../../domain/entities/task.dart';
import '../../domain/repositories/task_repository.dart';

// Provider del LocalDatabase
final localDatabaseProvider = Provider<LocalDatabase>((ref) {
  return LocalDatabase.instance;
});

// Provider del Repository
final taskRepositoryProvider = Provider<TaskRepository>((ref) {
  final localDatabase = ref.watch(localDatabaseProvider);
  return TaskRepositoryImpl(localDatabase);
});

// StateNotifier para manejar el estado de las tareas
class TaskNotifier extends StateNotifier<AsyncValue<List<Task>>> {
  final TaskRepository _repository;

  TaskNotifier(this._repository) : super(const AsyncValue.loading()) {
    loadTasks();
  }

  // Cargar todas las tareas - SIN PERDER EL ESTADO
  Future<void> loadTasks() async {
    state = const AsyncValue.loading();
    try {
      final tasks = await _repository.getAllTasks();
      state = AsyncValue.data(tasks);
    } catch (e, stackTrace) {
      state = AsyncValue.error(e, stackTrace);
    }
  }

  // Crear nueva tarea
  Future<void> createTask(String title) async {
    if (title.trim().isEmpty) return;

    try {
      final newTask = Task(title: title.trim());
      await _repository.createTask(newTask);
      await loadTasks(); // Recargar lista - Se me pasaba
    } catch (e) {
      // Manejar error sin cambiar el estado actual
      rethrow;
    }
  }

  // Actualizar tarea
  Future<void> updateTask(Task task) async {
    try {
      final updatedTask = task.copyWith(updatedAt: DateTime.now());
      await _repository.updateTask(updatedTask);
      await loadTasks(); // Recargar lista
    } catch (e) {
      rethrow;
    }
  }

  // Alternar estado de completado
  Future<void> toggleTaskCompletion(Task task) async {
    try {
      final updatedTask = task.copyWith(
        isCompleted: !task.isCompleted,
        updatedAt: DateTime.now(),
      );
      await _repository.updateTask(updatedTask);
      await loadTasks(); // Recargar lista
    } catch (e) {
      rethrow;
    }
  }

  // Eliminar tarea
  Future<void> deleteTask(int id) async {
    try {
      await _repository.deleteTask(id);
      await loadTasks(); // Recargar lista
    } catch (e) {
      rethrow;
    }
  }

  // Eliminar todas las tareas
  Future<void> deleteAllTasks() async {
    try {
      await _repository.deleteAllTasks();
      await loadTasks(); // Recargar lista
    } catch (e) {
      rethrow;
    }
  }

  // Obtener estadísticas
  Map<String, int> getStatistics() {
    return state.when(
      data: (tasks) {
        final completed = tasks.where((task) => task.isCompleted).length;
        final pending = tasks.where((task) => !task.isCompleted).length;
        return {
          'total': tasks.length,
          'completed': completed,
          'pending': pending,
        };
      },
      loading: () => {'total': 0, 'completed': 0, 'pending': 0},
      error: (_, __) => {'total': 0, 'completed': 0, 'pending': 0},
    );
  }
}

// Provider principal de tasks
final taskProvider =
    StateNotifierProvider<TaskNotifier, AsyncValue<List<Task>>>((ref) {
  final repository = ref.watch(taskRepositoryProvider);
  return TaskNotifier(repository);
});

// Provider para estadísticas
final taskStatsProvider = Provider<Map<String, int>>((ref) {
  final tasksState = ref.watch(taskProvider);
  return tasksState.when(
    data: (tasks) {
      final completed = tasks.where((task) => task.isCompleted).length;
      final pending = tasks.where((task) => !task.isCompleted).length;
      return {
        'total': tasks.length,
        'completed': completed,
        'pending': pending,
      };
    },
    loading: () => {'total': 0, 'completed': 0, 'pending': 0},
    error: (_, __) => {'total': 0, 'completed': 0, 'pending': 0},
  );
});

// Provider para filtrar tareas
enum TaskFilter { all, completed, pending }

final taskFilterProvider = StateProvider<TaskFilter>((ref) => TaskFilter.all);

final filteredTasksProvider = Provider<AsyncValue<List<Task>>>((ref) {
  final tasksAsync = ref.watch(taskProvider);
  final filter = ref.watch(taskFilterProvider);

  return tasksAsync.when(
    data: (tasks) {
      List<Task> filteredTasks;
      switch (filter) {
        case TaskFilter.completed:
          filteredTasks = tasks.where((task) => task.isCompleted).toList();
          break;
        case TaskFilter.pending:
          filteredTasks = tasks.where((task) => !task.isCompleted).toList();
          break;
        case TaskFilter.all:
          filteredTasks = tasks;
          break;
      }
      return AsyncValue.data(filteredTasks);
    },
    loading: () => const AsyncValue.loading(),
    error: (error, stack) => AsyncValue.error(error, stack),
  );
});