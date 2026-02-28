import 'package:get_it/get_it.dart';
import '../../features/auth/data/datasource/auth_local_ds.dart';
import '../../features/auth/data/datasource/auth_remote_ds.dart';
import '../../features/auth/data/repository/auth_repo_impl.dart';
import '../../features/auth/domain/repository/auth_repository.dart';
import '../../features/auth/domain/usecase/login_usecase.dart';
import '../network/api_client.dart';

final sl = GetIt.instance;

Future<void> init() async {

  // Core
  sl.registerLazySingleton<ApiClient>(() => ApiClient());

  // DataSources
  sl.registerLazySingleton<AuthRemoteDataSource>(() => AuthRemoteDataSource(sl()));
  sl.registerLazySingleton<AuthLocalDataSource>(() => AuthLocalDataSource());

  // Repository
  sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl(), sl()));

  // UseCase
  sl.registerLazySingleton<LoginUseCase>(() => LoginUseCase(sl()));

}