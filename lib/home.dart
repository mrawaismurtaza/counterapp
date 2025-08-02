import 'package:counterapp/bloc/counter_bloc.dart';
import 'package:counterapp/bloc/counter_event.dart';
import 'package:counterapp/bloc/counter_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {

  void onPressedIncrement() {
    context.read<CounterBloc>().add(IncrementCounter());
  }

  void onPressedDecrement() {
    context.read<CounterBloc>().add(DecrementCounter());
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter App'),
      ),
      body: BlocBuilder<CounterBloc, CounterState>(
        builder: (context, state) {
          if ( state is CounterInitial ) {
            return Center(
              child: Text('Counter is not initialized'),
            );
          } else if ( state is CounterValue ) {
            return Center(
              child: Text(
                '${state.value}',
                style: TextStyle(fontSize: 24),
              ),
            );
          } else {
            return Center(
              child: Text('Unknown state'),
            );
          }
        },
      ),
      floatingActionButton: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          FloatingActionButton(onPressed: onPressedIncrement,
            child: const Icon(Icons.add),
          ),
          const SizedBox(width: 10),
          FloatingActionButton(
            onPressed: onPressedDecrement,
            child: const Icon(Icons.remove),
          ),
        ],
      ),
    );
  }
}