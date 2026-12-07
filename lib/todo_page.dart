import 'package:flutter/material.dart';

class Task {
  String title;
  bool done;
  Task(this.title, {this.done = false});
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  final _ctrl = TextEditingController();
  final List<Task> _tasks = [];

  void _add() {
    final text = _ctrl.text.trim();
    if (text.isEmpty) return;
    setState(() => _tasks.add(Task(text)));
    _ctrl.clear();
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _ctrl,
                  decoration: const InputDecoration(hintText: 'New task'),
                  onSubmitted: (_) => _add(),
                ),
              ),
              IconButton(icon: const Icon(Icons.add), onPressed: _add),
            ],
          ),
          const SizedBox(height: 12),
          Expanded(
            child: _tasks.isEmpty
                ? const Center(child: Text('No tasks yet'))
                : ListView.builder(
                    itemCount: _tasks.length,
                    itemBuilder: (_, i) {
                      final t = _tasks[i];
                      return ListTile(
                        leading: Checkbox(
                          value: t.done,
                          onChanged: (v) => setState(() => t.done = v!),
                        ),
                        title: Text(
                          t.title,
                          style: TextStyle(
                            decoration:
                                t.done ? TextDecoration.lineThrough : null,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.delete),
                          onPressed: () => setState(() => _tasks.removeAt(i)),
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