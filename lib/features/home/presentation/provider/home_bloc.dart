import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_event.dart';
import 'home_state.dart';


class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<LoadHomeEvent>(_onLoad);
  }

  Future<void> _onLoad(
      LoadHomeEvent event,
      Emitter<HomeState> emit,
      ) async {
    emit(HomeLoading());

    await Future.delayed(const Duration(seconds: 1));

    emit(HomeLoaded());
  }
}