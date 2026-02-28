import 'package:hive/hive.dart';


class AuthLocalDataSource {

  Future<void> cacheUser(String name) async {
    final box = await Hive.openBox('authBox');
    await box.put('user_name', name);
  }

  Future<String?> getCachedUser() async {
    final box = await Hive.openBox('authBox');
    return box.get('user_name');
  }
}