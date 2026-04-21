import 'package:flutter/material.dart';
import '../models/task.dart';

class PantallaTareas extends StatefulWidget {
  const PantallaTareas({super.key});

  @override
  State<PantallaTareas> createState() => _PantallaTareasState();
}

class _PantallaTareasState extends State<PantallaTareas> {
  final List<Task> _tareas = [];
  final TextEditingController _controller = TextEditingController();
  int _contadorId = 0;

  void _agregarTarea() {
    final texto = _controller.text.trim();
    if (texto.isNotEmpty) {
      setState(() {
        _contadorId++;
        _tareas.add(Task(id: _contadorId, title: texto));
        _controller.clear();
      });
    }
  }

  void _eliminarTarea(int index) {
    setState(() {
      _tareas.removeAt(index);
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int pendientes = _tareas.where((t) => !t.complete).length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lista de Tareas'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      labelText: 'Nueva tarea',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _agregarTarea(),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: _agregarTarea,
                  icon: const Icon(Icons.add),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Text('$pendientes tareas pendientes',
                style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: _tareas.length,
              itemBuilder: (context, index) {
                final tarea = _tareas[index];
                return ListTile(
                  leading: Checkbox(
                    value: tarea.complete,
                    onChanged: (val) => setState(() => tarea.complete = val!),
                  ),
                  title: Text(
                    tarea.title,
                    style: TextStyle(
                      color: tarea.complete ? Colors.grey : Colors.black,
                      decoration: tarea.complete ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _eliminarTarea(index),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}