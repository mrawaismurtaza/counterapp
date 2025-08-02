import 'package:counterapp/model/counter_model.dart';

class CounterRepository {
  CounterModel _counter = CounterModel(0);

  CounterModel get counter => _counter;

  Future<void> saveCounter(CounterModel counter) async {
    // Simulate a save operation, e.g., to a database or shared preferences
    _counter = counter;
  }
}