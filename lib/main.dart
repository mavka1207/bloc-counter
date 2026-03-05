import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'bloc/counter_bloc.dart';
// import 'bloc/counter_event.dart';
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
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        scaffoldBackgroundColor: const Color(0xFFF5EFFD), // fallback to light purple if the gradient is not visible
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.deepPurple,
          foregroundColor: Color.fromARGB(255, 253, 252, 252),
          elevation: 0,
        ),
        useMaterial3: true,
      ),
      home: BlocProvider( // provide the CounterBloc to the widget tree
        create: (_) => CounterBloc(),
        child: const Home(), // the home screen of our app, which will display the counter and buttons
      ),
    );
  }
}
