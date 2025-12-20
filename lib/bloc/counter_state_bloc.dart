
sealed class CounterStateBloc{
  final int count;
  CounterStateBloc(this.count);
}
class CounterInit extends CounterStateBloc{
  CounterInit():super(0);
}

class CounterUpdate extends CounterStateBloc{
  CounterUpdate(super.count);
}