import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/task.dart';
import '../providers/tasks_provider.dart';
import '../services/processing_service.dart';

class TasksScreen extends ConsumerStatefulWidget {
  const TasksScreen({super.key});

  @override
  ConsumerState<TasksScreen> createState() => _TasksScreenState();
}

class _TasksScreenState extends ConsumerState<TasksScreen> {
  bool _procesando = false;
  Map<String, dynamic>? _resultado;

  final _processingService = ProcessingService();

  Future<void> _procesarRegistros() async {
    setState(() {
      _procesando = true;
      _resultado = null;
    });

    try {
      final resultado =
          await _processingService.procesarRegistros(cantidad: 100000);

      if (!mounted) return;

      setState(() {
        _resultado = resultado;
        _procesando = false;
      });

      _mostrarSnack('¡100,000 registros procesados!', Colors.green);
    } catch (error) {
      if (!mounted) return;

      setState(() => _procesando = false);
      _mostrarSnack('Error al procesar: $error', Colors.red);
    }
  }

  void _mostrarSnack(String mensaje, Color color) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje), backgroundColor: color),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tareasAsync = ref.watch(tasksProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Mis tareas'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          _panelProcesamiento(),
          const Divider(height: 1),
          Expanded(child: _listaTareas(tareasAsync)),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => _mostrarFormulario(context, ref),
        icon: const Icon(Icons.add),
        label: const Text('Nueva tarea'),
      ),
    );
  }

  // ---------- Panel de procesamiento ----------

  Widget _panelProcesamiento() {
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                const Icon(Icons.memory, color: Colors.indigo),
                const SizedBox(width: 8),
                const Expanded(
                  child: Text(
                    'Procesamiento en segundo plano',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                if (_resultado != null)
                  const Icon(Icons.check_circle, color: Colors.green),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              'Genera y procesa 100,000 registros en un Isolate '
              'sin bloquear la interfaz.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: _procesando ? null : _procesarRegistros,
              icon: const Icon(Icons.play_arrow),
              label: const Text('Procesar 100,000 registros'),
            ),
            if (_procesando) ...[
              const SizedBox(height: 16),
              const LinearProgressIndicator(),
              const SizedBox(height: 8),
              const Text(
                'Procesando...',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.black54),
              ),
            ],
            if (_resultado != null) ...[
              const Divider(height: 24),
              _filaResultado('Total', _resultado!['total'], Colors.indigo),
              _filaResultado(
                'Completados',
                _resultado!['completados'],
                Colors.green,
              ),
              _filaResultado(
                'Pendientes',
                _resultado!['pendientes'],
                Colors.orange,
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _filaResultado(String titulo, dynamic valor, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(titulo),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              '$valor',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ---------- Lista de tareas ----------

  Widget _listaTareas(AsyncValue<List<Task>> tareasAsync) {
    return tareasAsync.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (error, stack) => Center(child: Text('Error: $error')),
      data: (tareas) {
        if (tareas.isEmpty) return _estadoVacio();

        return ListView.builder(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 80),
          itemCount: tareas.length,
          itemBuilder: (context, index) => _tarjetaTarea(tareas[index]),
        );
      },
    );
  }

  Widget _tarjetaTarea(Task tarea) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: Checkbox(
          value: tarea.completado,
          onChanged: (_) =>
              ref.read(tasksProvider.notifier).cambiarCompletado(tarea),
        ),
        title: Text(
          tarea.titulo,
          style: TextStyle(
            fontWeight: FontWeight.w600,
            decoration: tarea.completado
                ? TextDecoration.lineThrough
                : TextDecoration.none,
            color: tarea.completado ? Colors.grey : null,
          ),
        ),
        subtitle: Text(tarea.descripcion),
        trailing: PopupMenuButton<String>(
          onSelected: (opcion) {
            if (opcion == 'editar') {
              _mostrarFormulario(context, ref, tarea: tarea);
            } else if (opcion == 'eliminar') {
              ref.read(tasksProvider.notifier).eliminarTarea(tarea.id);
            }
          },
          itemBuilder: (context) => const [
            PopupMenuItem(value: 'editar', child: Text('Editar')),
            PopupMenuItem(value: 'eliminar', child: Text('Eliminar')),
          ],
        ),
      ),
    );
  }

  Widget _estadoVacio() {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.task_alt, size: 75, color: Colors.grey),
          SizedBox(height: 16),
          Text(
            'No tienes tareas todavía',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.w500),
          ),
          SizedBox(height: 4),
          Text(
            'Toca "Nueva tarea" para empezar',
            style: TextStyle(color: Colors.black54),
          ),
        ],
      ),
    );
  }

  // ---------- Formulario ----------

  void _mostrarFormulario(
    BuildContext context,
    WidgetRef ref, {
    Task? tarea,
  }) {
    final tituloController = TextEditingController(text: tarea?.titulo ?? '');
    final descripcionController =
        TextEditingController(text: tarea?.descripcion ?? '');

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(tarea == null ? 'Nueva tarea' : 'Editar tarea'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: tituloController,
                decoration: const InputDecoration(
                  labelText: 'Título',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descripcionController,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Descripción',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final titulo = tituloController.text.trim();
                final descripcion = descripcionController.text.trim();
                if (titulo.isEmpty) return;

                final notifier = ref.read(tasksProvider.notifier);

                if (tarea == null) {
                  await notifier.agregarTarea(
                    titulo: titulo,
                    descripcion: descripcion,
                  );
                } else {
                  await notifier.actualizarTarea(
                    tarea.copyWith(titulo: titulo, descripcion: descripcion),
                  );
                }

                if (dialogContext.mounted) Navigator.pop(dialogContext);
              },
              child: const Text('Guardar'),
            ),
          ],
        );
      },
    );
  }
}