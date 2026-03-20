import 'package:flutter/material.dart';
import 'screens/todo_list_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Todo List',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFFB4E4FF),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFB4E4FF),
          background: const Color(0xFFFAF9FF),
        ),
      ),
      home: const TodoListScreen(),
    );
  }
}
