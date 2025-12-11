import 'package:flutter/material.dart';
import 'pages/register_page.dart';
import 'pages/todo_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Routing
      initialRoute: "/",
      routes: {
        "/": (context) => const RegisterPage(),
        "/todo": (context) => const TodoPage(),
      },
    );
  }
}
