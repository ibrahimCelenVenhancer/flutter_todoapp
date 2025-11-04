import 'package:flutter/foundation.dart';
import '../models/todo.dart';

class TodoProvider extends ChangeNotifier {
  final List<Todo> _items = <Todo>[];

  List<Todo> get items => List.unmodifiable(_items);

  void addTodo(String title) {
    _items.add(Todo(title: title));
    notifyListeners();
  }

  void toggleTodo(int index, bool isDone) {
    if (index < 0 || index >= _items.length) return;
    _items[index] = _items[index].copyWith(isDone: isDone);
    notifyListeners();
  }

  void deleteTodo(int index) {
    if (index < 0 || index >= _items.length) return;
    _items.removeAt(index);
    notifyListeners();
  }
}
