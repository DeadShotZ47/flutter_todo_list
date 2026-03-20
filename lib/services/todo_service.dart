import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo_model.dart';

class TodoService {
  static const String _todosKey = 'todos_list';

  Future<void> saveList(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedTodos = jsonEncode(
      todos.map((todo) => todo.toJson()).toList(),
    );
    await prefs.setString(_todosKey, encodedTodos);
  }

  Future<List<Todo>> loadList() async {
    final prefs = await SharedPreferences.getInstance();
    final String? encodedTodos = prefs.getString(_todosKey);
    
    if (encodedTodos == null) {
      return [];
    }

    final List<dynamic> decodedTodos = jsonDecode(encodedTodos);
    return decodedTodos
        .map((item) => Todo.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<void> addTodo(Todo todo) async {
    final todos = await loadList();
    todos.add(todo);
    await saveList(todos);
  }

  Future<void> updateTodo(Todo updatedTodo) async {
    final todos = await loadList();
    final index = todos.indexWhere((t) => t.id == updatedTodo.id);
    if (index != -1) {
      todos[index] = updatedTodo;
      await saveList(todos);
    }
  }

  Future<void> deleteTodo(String id) async {
    final todos = await loadList();
    todos.removeWhere((t) => t.id == id);
    await saveList(todos);
  }
}
