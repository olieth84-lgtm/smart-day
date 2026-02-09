import 'dart:convert';
import 'package:crypto/crypto.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static String hashPassword(String password) {
    final bytes = utf8.encode(password);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }

  static Future<bool> register(String login, String password) async {
    final prefs = await SharedPreferences.getInstance();

    if (prefs.containsKey('user_$login')) {
      return false; // логин уже существует
    }

    final hash = hashPassword(password);
    await prefs.setString('user_$login', hash);
    return true;
  }

  static Future<bool> login(String login, String password) async {
    final prefs = await SharedPreferences.getInstance();

    if (!prefs.containsKey('user_$login')) return false;

    final savedHash = prefs.getString('user_$login');
    final inputHash = hashPassword(password);

    return savedHash == inputHash;
  }
}

