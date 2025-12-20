import 'package:bloc/bloc.dart';

import 'counter_state_cubit.dart';


class CounterCubit extends Cubit<CounterState> {
  CounterCubit(): super(CounterInit());

  void increment(){
    emit(CounterUpdate(state.count +1));
  }
  void decrement(){
    emit(CounterUpdate(state.count -1));
  }
}
