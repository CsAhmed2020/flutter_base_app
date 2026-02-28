

import '../../domain/entity/user.dart';
import '../model/user_model.dart';

extension UserMapper on UserModel {
  User toEntity() => User(id: id, name: name);
}