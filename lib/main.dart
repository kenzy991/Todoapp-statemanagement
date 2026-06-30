import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'todoscreen.dart';
import 'todocubit.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    //use BlocProvider to provide cubit in ui
    return BlocProvider(
      create: (context) => Todocubit(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: Todoscreen(),
      ),
    );
  }
}
