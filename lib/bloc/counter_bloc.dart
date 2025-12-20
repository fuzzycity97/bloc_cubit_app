import 'dart:async';

import 'package:bloc_cubit_app/bloc/counter_event.dart';
import 'package:bloc_cubit_app/bloc/counter_state_bloc.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterBloc extends Bloc<CounterEvent,CounterStateBloc>{
  CounterBloc(): super(CounterInit()){


    on<IncrementEvent>(_increment);


    on<DecrementEvent>((event, emit){
      emit(CounterUpdate(state.count -1));
    });
  }



  FutureOr<void> _increment(IncrementEvent event, Emitter<CounterStateBloc> emit) {
    emit(CounterUpdate(state.count +1));

  }
}