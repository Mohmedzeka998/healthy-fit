import 'package:shared_preferences/shared_preferences.dart';

class AuthService {

  static Future<void> register({
    required String email,
    required String password,
  }) async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setString(
      'registeredEmail',
      email,
    );

    await prefs.setString(
      'registeredPassword',
      password,
    );
  }

  static Future<bool> login({
    required String email,
    required String password,
  }) async {

    final prefs =
        await SharedPreferences.getInstance();

    String? savedEmail =
        prefs.getString(
      'registeredEmail',
    );

    String? savedPassword =
        prefs.getString(
      'registeredPassword',
    );

    if (
        email == savedEmail &&
        password == savedPassword) {

      await prefs.setBool(
        'isLoggedIn',
        true,
      );

      return true;
    }

    return false;
  }

  static Future<void> logout() async {

    final prefs =
        await SharedPreferences.getInstance();

    await prefs.setBool(
      'isLoggedIn',
      false,
    );
  }

  static Future<bool> isLoggedIn()
  async {

    final prefs =
        await SharedPreferences.getInstance();

    return prefs.getBool(
          'isLoggedIn',
        ) ??
        false;
  }
}