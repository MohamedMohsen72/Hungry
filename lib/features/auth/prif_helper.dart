import 'package:shared_preferences/shared_preferences.dart';

class PrefHelper {
  static const String tokenkey = 'outhtoken';
  static Future<void> SaveToken(String token) async {
    final pref = await SharedPreferences.getInstance();
    pref.setString(tokenkey, token);
  }

  static Future<String?> getToken() async {
    final pref = await SharedPreferences.getInstance();
    pref.get(tokenkey);
  }

  static Future<void> removeToken() async {
    final pref = await SharedPreferences.getInstance();
    pref.remove(tokenkey);
  }
}
