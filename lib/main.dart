import 'package:flutter/material.dart';
import 'package:flutter_todoapp/screens/home_screen.dart';
import 'package:provider/provider.dart';
import 'state/todo_provider.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider<TodoProvider>(
      create: (context) => TodoProvider(),
      child: MaterialApp(home: const HomeScreen()),
    );
  }
}
