import 'package:counterapp/bloc/counter_event.dart';
import 'package:counterapp/bloc/counter_state.dart';
import 'package:counterapp/model/counter_model.dart';
import 'package:counterapp/repository/counter_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {

  CounterRepository _counterRepository;

  CounterBloc(this._counterRepository) : super(CounterInitial()) {
    
  on<IncrementCounter>(_incrementCounter);
  on<DecrementCounter>(_decrementCounter);
  }



  Future<void> _incrementCounter( IncrementCounter event, Emitter<CounterState> emit) async {
    final currentCounter = _counterRepository.counter;
    final newCounter = currentCounter.value + 1;
    await _counterRepository.saveCounter(CounterModel(newCounter));
    emit(CounterValue(newCounter));
  }

  Future<void> _decrementCounter( DecrementCounter event, Emitter<CounterState> emit) async {
    final currentCounter = _counterRepository.counter;
    final newCounter = currentCounter.value - 1;
    await _counterRepository.saveCounter(CounterModel(newCounter));
    emit(CounterValue(newCounter));
  }

}
