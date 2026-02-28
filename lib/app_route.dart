
import 'package:flutter/material.dart';
import 'package:flutter_base_app/features/auth/presentation/screen/auth_screen.dart';
import 'package:flutter_base_app/features/home/presentation/screen/home_screen.dart';



class AppRoute {
  static final GlobalKey<NavigatorState> mainNavigatorKey =
      GlobalKey<NavigatorState>();

  static final Map<String, Widget Function(BuildContext)> routes = {
    AuthScreen.routeName: (ctx) => AuthScreen(),
    HomeScreen.routeName: (ctx) => const HomeScreen(),
  };
}
