
import '../../domain/entity/user.dart';
import '../../domain/repository/auth_repository.dart';
import '../datasource/auth_local_ds.dart';
import '../datasource/auth_remote_ds.dart';
import '../mapper/user_mapper.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remote;
  final AuthLocalDataSource local;

  AuthRepositoryImpl(this.remote, this.local);

  @override
  Future<User> login(String email, String password) async {
    final model = await remote.login(email, password);
    await local.cacheUser(model.name);
    return model.toEntity();
  }

  @override
  Future<User> signUp(String email, String password) async {
    final model = await remote.signUp(email, password);
    await local.cacheUser(model.name);
    return model.toEntity();
  }
}