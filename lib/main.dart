import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_bloc/screens/home/api/home_api.dart';
import 'package:learn_bloc/screens/home/home_screen.dart';
import 'package:learn_bloc/screens/sign_in/bloc/sign_in_bloc.dart';
import 'package:learn_bloc/screens/sign_in/sign_in_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // HomeApi homeApi = HomeApi();
  // homeApi.fetchToDo();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      home: BlocProvider(
        create: (context) => SignInBloc(),
        child: HomeScreen(),
      ),
    );
  }
}
