import 'package:flutter/material.dart';
import 'package:learn_bloc/models/to_do_model.dart';
import 'package:learn_bloc/screens/home/api/home_api.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<List<ToDo>> _fetchTodos() async {
    return await HomeApi().fetchToDo();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("ToDo List")),
      body: FutureBuilder<List<ToDo>>(
        future: _fetchTodos(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No ToDo items found"));
          }

          final todos = snapshot.data!;

          return ListView.builder(
            itemCount: todos.length,
            itemBuilder: (context, index) {
              final todo = todos[index];
              return ListTile(
                  title: Text(todo.title),
                  subtitle: Text('Completed: ${todo.completed}'),
                  leading: Text('${todo.id}'));
            },
          );
        },
      ),
    );
  }
}
