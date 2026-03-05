import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/counter_bloc.dart';
import 'bloc/counter_event.dart';
import 'bloc/simple_observer.dart';
import 'widgets/home.dart';

void main() {
  Bloc.observer = SimpleObserver(); // set the Bloc observer to our simple observer
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Counter Bloc',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: BlocProvider( // provide the CounterBloc to the widget tree
        create: (_) => CounterBloc(),
        child: const Home(), // the home screen of our app, which will display the counter and buttons
      ),
    );
  }
}
