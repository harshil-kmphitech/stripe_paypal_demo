import 'package:stripe_demo/app/utils/helpers/exporter.dart';

extension SharedPreferencesX on SharedPreferences {
  String? get getToken {
    return getString('token');
  }

  set setToken(String? value) {
    if (value == null) {
      remove('token');
    } else {
      setString('token', value);
    }
  }

  String? get getUserData {
    return getString('userData');
  }

  set setUserData(String? value) {
    if (value == null) {
      remove('userData');
    } else {
      setString('userData', value);
    }
  }

  String? get getUserId {
    return getString('userIdKey');
  }

  set setUserId(String? value) {
    if (value == null) {
      remove('userIdKey');
    } else {
      setString('userIdKey', value);
    }
  }
}
