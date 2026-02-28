import 'dart:async';

import '../../../../core/network/api_client.dart';
import '../model/user_model.dart';


class AuthRemoteDataSource {
  final ApiClient apiClient;

  AuthRemoteDataSource(this.apiClient);

  Future<UserModel> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    // Mock validation
    if (email == "test@test.com") {
      return UserModel(id: "1", name: "Gaming User");
    } else {
      throw Exception("Invalid credentials");
    }
  }

  Future<UserModel> signUp(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));
    return UserModel(id: "2", name: "New Gamer");
  }
}