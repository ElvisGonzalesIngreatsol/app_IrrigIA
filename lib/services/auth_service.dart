import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _tokenKey = 'auth_token';
  static const String _userKey = 'user_data';

  // Simulación de login - en producción conectaría con la API real
  static Future<bool> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1)); // Simular delay de red

    // Credenciales de prueba
    if (email == 'admin@irrigia.com' && password == 'admin123') {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, 'mock_token_123');
      await prefs.setString(_userKey, jsonEncode({
        'id': '1',
        'name': 'Administrador IrrigIa',
        'email': email,
        'role': 'admin',
      }));
      return true;
    }
    
    if (email == 'cliente@irrigia.com' && password == 'cliente123') {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, 'mock_token_456');
      await prefs.setString(_userKey, jsonEncode({
        'id': '2',
        'name': 'Cliente Banano',
        'email': email,
        'role': 'client',
      }));
      return true;
    }

    return false;
  }

  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey) != null;
  }

  static Future<Map<String, dynamic>> getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userData = prefs.getString(_userKey);
    if (userData != null) {
      return jsonDecode(userData);
    }
    return {};
  }

  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
    await prefs.remove(_userKey);
  }
}
