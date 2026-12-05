import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../models/task.dart';
import '../services/database_service.dart';

final tasksProvider =
    AsyncNotifierProvider<TasksNotifier, List<Task>>(TasksNotifier.new);

class TasksNotifier extends AsyncNotifier<List<Task>> {
  final DatabaseService _database = DatabaseService.instance;

  @override
  Future<List<Task>> build() async {
    return _database.obtenerTareas();
  }

  Future<void> agregarTarea({
    required String titulo,
    required String descripcion,
  }) async {
    state = await AsyncValue.guard(() async {
      final tarea = Task(
        id: const Uuid().v4(),
        titulo: titulo,
        descripcion: descripcion,
        completado: false,
        fechaCreacion: DateTime.now(),
      );

      await _database.insertarTarea(tarea);
      return _database.obtenerTareas();
    });
  }

  Future<void> actualizarTarea(Task tarea) async {
    state = await AsyncValue.guard(() async {
      await _database.actualizarTarea(tarea);
      return _database.obtenerTareas();
    });
  }

  Future<void> cambiarCompletado(Task tarea) async {
    final tareaActualizada = tarea.copyWith(completado: !tarea.completado);
    await actualizarTarea(tareaActualizada);
  }

  Future<void> eliminarTarea(String id) async {
    state = await AsyncValue.guard(() async {
      await _database.eliminarTarea(id);
      return _database.obtenerTareas();
    });
  }
}