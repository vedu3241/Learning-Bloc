import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:learn_bloc/models/to_do_model.dart';

class HomeApi {
  Future<List<ToDo>> fetchToDo() async {
    final response = await http.get(
      Uri.parse("https://jsonplaceholder.typicode.com/todos/"),
    );

    if (response.statusCode == 200) {
      final List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData
          .map((json) => ToDo.fromJson(json as Map<String, dynamic>))
          .toList();
    } else {
      throw Exception('Failed to load ToDos');
    }
  }
}
