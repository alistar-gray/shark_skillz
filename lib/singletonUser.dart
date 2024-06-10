
import 'package:sharkSkills/Credentials/model/authModel.dart';

class SingletonUser {
  static final SingletonUser singletonClass = SingletonUser._internal();

  UserDetails? user;
  factory SingletonUser() {
    return singletonClass;
  }
  void setUser(UserDetails users) {
    user = users;
  }

  UserDetails? get getUser {
    return user;
  }

  SingletonUser._internal();
}
