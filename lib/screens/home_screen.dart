import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../state/todo_provider.dart';
import 'farm_page_entry.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _todoController = TextEditingController();

  @override
  void dispose() {
    _todoController.dispose();
    super.dispose();
  }

  void _addTodo() {
    final String text = _todoController.text.trim();
    if (text.isEmpty) return;
    final todos = context.read<TodoProvider>();
    todos.addTodo(text);
    _todoController.clear();
  }

  void _toggleTodo(int index, bool? value) {
    final todos = context.read<TodoProvider>();
    todos.toggleTodo(index, value ?? false);
  }

  void _deleteTodo(int index) {
    final todos = context.read<TodoProvider>();
    todos.deleteTodo(index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green.shade500,
        title: const Text(
          'Todo App',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
      body: Column(
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const FarmPageEntry(),
                  ),
                );
              },
              child: const Text('Go to Farm'),
            ),
          ),
          const Divider(height: 0),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: TextField(
                    controller: _todoController,
                    decoration: const InputDecoration(
                      hintText: 'Add a new task...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _addTodo(),
                  ),
                ),
                const SizedBox(width: 8),
                ElevatedButton(onPressed: _addTodo, child: const Text('Add')),
              ],
            ),
          ),
          const Divider(height: 0),
          Expanded(
            child: Consumer<TodoProvider>(
              builder: (context, todos, _) {
                if (todos.items.isEmpty) {
                  return const Center(child: Text('There are no tasks yet!'));
                }
                return ListView.separated(
                  itemCount: todos.items.length,
                  separatorBuilder: (_, __) => const Divider(height: 0),
                  itemBuilder: (BuildContext context, int index) {
                    final item = todos.items[index];
                    return CheckboxListTile(
                      value: item.isDone,
                      onChanged: (bool? v) => _toggleTodo(index, v),
                      title: Text(
                        item.title,
                        style: TextStyle(
                          decoration: item.isDone
                              ? TextDecoration.lineThrough
                              : null,
                          color: item.isDone ? Colors.grey : null,
                        ),
                      ),
                      secondary: IconButton(
                        icon: const Icon(Icons.delete_outline),
                        onPressed: () => _deleteTodo(index),
                        tooltip: 'Delete task',
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
