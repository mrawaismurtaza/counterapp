class CounterModel {
  final int value;

  CounterModel(this.value);

  CounterModel increment() {
    return CounterModel(value + 1);
  }

  CounterModel decrement() {
    return CounterModel(value - 1);
  }
}