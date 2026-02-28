import 'package:equatable/equatable.dart';

import '../../domain/entity/user.dart';


class AuthState extends Equatable {
  const AuthState();

  @override
  List<Object?> get props => [];
}

class AuthInitialState extends AuthState {}

class AuthLoadingState extends AuthState {}

class AuthErrorState extends AuthState {
  final String errorMassage;
  const AuthErrorState(this.errorMassage);

  @override
  List<Object> get props => [errorMassage];
}

class AuthSuccessState extends AuthState {
  final User user;
  const AuthSuccessState(this.user);

  @override
  List<Object> get props => [user];
}