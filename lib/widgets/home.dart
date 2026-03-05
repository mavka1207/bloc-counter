import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/counter_bloc.dart';
import '../bloc/counter_event.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Counter Bloc')),
      body: Center(
        child: BlocBuilder<CounterBloc, int>( // listen to the CounterBloc and rebuild when the state changes
          builder: (context, state) {
            return Text(
              '$state',
              style: Theme.of(context).textTheme.headlineMedium,
            );
          },
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          FloatingActionButton(
            heroTag: 'increment', // unique hero tag for the increment button
            onPressed: () =>
                context.read<CounterBloc>().add(CounterEvent.increment), // add the increment event to the CounterBloc when the button is pressed
            child: const Icon(Icons.add),
          ),
          const SizedBox(height: 8),
          FloatingActionButton(
            heroTag: 'decrement', // unique hero tag for the decrement button
            onPressed: () =>
                context.read<CounterBloc>().add(CounterEvent.decrement), // add the decrement event to the CounterBloc when the button is pressed
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}
