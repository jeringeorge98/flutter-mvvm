import 'package:flutter/foundation.dart';
import 'package:mvvm/data/models/login_response.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPreferencesServices extends ChangeNotifier {
  static const SESSION_TOKEN_KEY = 'session_token';
  Future<bool> saveUser(User userdata) async {
    try {
      final SharedPreferences sp = await SharedPreferences.getInstance();
      sp.setString(SESSION_TOKEN_KEY, userdata.token ?? "");
      notifyListeners();
      return true;
    } catch (e) {
      throw Exception(e);
    }
  }

  Future<User> getUser() async {
    final SharedPreferences sp = await SharedPreferences.getInstance();
    final String? token = sp.getString(SESSION_TOKEN_KEY);
    return User(token: token);
  }

  Future<bool> remove() async {
    try {
      final SharedPreferences sp = await SharedPreferences.getInstance();
      sp.remove(SESSION_TOKEN_KEY);
      notifyListeners();
      return true;
    } catch (e) {
      throw Exception(e);
    }
  }
}
