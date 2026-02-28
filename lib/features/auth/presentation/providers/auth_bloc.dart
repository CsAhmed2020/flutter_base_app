import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

import '../../domain/usecase/login_usecase.dart';
import 'auth_event.dart';
import 'auth_state.dart';


class AuthBloc extends Bloc<AuthEvent, AuthState> {
  final LoginUseCase loginUseCase;

  AuthBloc(this.loginUseCase) : super(AuthInitialState()) {
    on<LoginEvent>(_onLogin);
    on<SignUpEvent>(_onSignUp);
  }

  Future<void> _onLogin(
      LoginEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoadingState());

    try {
      final user = await loginUseCase(event.email, event.password);
      emit(AuthSuccessState(user));
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }

  Future<void> _onSignUp(
      SignUpEvent event,
      Emitter<AuthState> emit,
      ) async {
    emit(AuthLoadingState());

    try {
      final user = await loginUseCase(event.email, event.password);
      emit(AuthSuccessState(user));
    } catch (e) {
      emit(AuthErrorState(e.toString()));
    }
  }
}


