import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:learn_bloc/screens/home/home_screen.dart';
import 'package:learn_bloc/screens/sign_in/bloc/sign_in_bloc.dart';
import 'package:learn_bloc/screens/sign_in/bloc/sign_in_event.dart';
import 'package:learn_bloc/screens/sign_in/bloc/sign_in_state.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // final _formKey = GlobalKey<FormState>();
    final _emailController = TextEditingController();
    final _passwordController = TextEditingController();

    return Scaffold(
        body: Center(
      child: Container(
        padding: EdgeInsets.symmetric(vertical: 100, horizontal: 20),
        decoration: BoxDecoration(
          border: Border.all(width: 1.2),
          borderRadius: BorderRadius.circular(20),
        ),
        width: 400,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Sign In",
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 25),
              //EMAIL
              BlocBuilder<SignInBloc, SignInState>(
                builder: (context, state) {
                  return TextFormField(
                    onChanged: (value) {
                      //Firing Event
                      BlocProvider.of<SignInBloc>(context).add(
                          SignInEmailTextChangedEvent(_emailController.text));
                    },
                    controller: _emailController,
                    decoration: InputDecoration(
                      errorText:
                          state.isEmailValid ? null : "Enter valid email",
                      labelText: 'Email',
                      prefixIcon: Icon(Icons.email),
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) => value == null || !value.contains('@')
                        ? 'Enter a valid email'
                        : null,
                  );
                },
              ),
              const SizedBox(height: 15),

              //PASSWORD
              BlocBuilder<SignInBloc, SignInState>(
                builder: (context, state) {
                  return TextFormField(
                    onChanged: (value) {
                      BlocProvider.of<SignInBloc>(context).add(
                        SignInPasswordTextChangedEvent(
                            _passwordController.text),
                      );
                    },
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      label: Text("Password"),
                      prefixIcon: Icon(Icons.lock),
                      errorText: state.isPasswordValid
                          ? null
                          : "Password must be > 5 characters",
                      border: OutlineInputBorder(),
                    ),
                  );
                },
              ),
              const SizedBox(height: 15),
              BlocConsumer<SignInBloc, SignInState>(
                listener: (context, state) {
                  if (state.isSuccess) {
                    Navigator.of(context).pushReplacement(
                      MaterialPageRoute(
                        builder: (context) => HomeScreen(),
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white),
                    onPressed: () {
                      BlocProvider.of<SignInBloc>(context)
                          .add(SignInSubmittedEvent());
                    },
                    child: state.isSubmitting
                        ? CircularProgressIndicator()
                        : Text("Sign In"),
                  );
                },
              )
            ],
          ),
        ),
      ),
    ));
  }
}
