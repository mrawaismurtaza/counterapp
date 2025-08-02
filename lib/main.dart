import 'package:counterapp/bloc/counter_bloc.dart';
import 'package:counterapp/home.dart';
import 'package:counterapp/repository/counter_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return
      MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) => CounterBloc(CounterRepository()),
          )
        ],
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const Home(),
        ),
      );
  }
}
