import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_base_app/features/auth/presentation/screen/auth_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'app_route.dart';
import 'core/config/app_env.dart';
import 'core/di/injection.dart';
import 'features/auth/domain/repository/auth_repository.dart';
import 'features/auth/presentation/providers/auth_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  AppEnv.init(
    flavor: Flavor.dev,
    baseUrl: "https://mock.api/",
    enableLogs: true,
  );
  await init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: AppRoute.mainNavigatorKey,
      routes: AppRoute.routes,
      home: BlocProvider(
        create: (_) => AuthBloc(sl()),
        child: const AuthScreen(),
      ),
    );
  }
}