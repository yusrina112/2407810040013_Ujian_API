import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/todo_model.dart';

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  bool isLoading = true;
  List<TodoModel> todos = [];

  Future<void> getTodos() async {
    var url = Uri.parse("https://dummyjson.com/todos");

    var response = await http.get(url);

    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      List list = data["todos"];

      todos = list.map((e) => TodoModel.fromJson(e)).toList();
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  void initState() {
    super.initState();
    getTodos();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Todo List")),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
  itemCount: todos.length,
  itemBuilder: (context, index) {
    var t = todos[index];

    return ListTile(
      title: Text(
        t.todo,
        style: TextStyle(
          fontSize: 16,
          color: t.completed ? Colors.green : Colors.black,
          decoration: t.completed
              ? TextDecoration.lineThrough
              : TextDecoration.none,
        ),
      ),

      trailing: Icon(
        t.completed ? Icons.check_circle : Icons.cancel,
        color: t.completed ? Colors.green : Colors.red,
      ),
    );
  },
)
    );
  }
}
