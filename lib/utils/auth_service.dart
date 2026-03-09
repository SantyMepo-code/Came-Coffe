import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  static const String _keyIsLoggedIn = 'isLoggedIn';
  static const String _keyUserEmail = 'userEmail';
  static const String _keyUserName = 'userName';
  static const String _keyUserPassword = 'userPassword';

  // Registrar usuario
  static Future<bool> register(String name, String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      // Verificar si el email ya existe
      final existingEmail = prefs.getString(_keyUserEmail);
      if (existingEmail == email) {
        return false; // Email ya registrado
      }
      
      // Guardar datos del usuario
      await prefs.setString(_keyUserName, name);
      await prefs.setString(_keyUserEmail, email);
      await prefs.setString(_keyUserPassword, password);
      await prefs.setBool(_keyIsLoggedIn, true);
      
      return true;
    } catch (e) {
      return false;
    }
  }

  // Iniciar sesión
  static Future<bool> login(String email, String password) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      
      final savedEmail = prefs.getString(_keyUserEmail);
      final savedPassword = prefs.getString(_keyUserPassword);
      
      if (savedEmail == email && savedPassword == password) {
        await prefs.setBool(_keyIsLoggedIn, true);
        return true;
      }
      
      return false;
    } catch (e) {
      return false;
    }
  }

  // Cerrar sesión
  static Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_keyIsLoggedIn, false);
  }

  // Verificar si está logueado
  static Future<bool> isLoggedIn() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_keyIsLoggedIn) ?? false;
  }

  // Obtener nombre del usuario
  static Future<String?> getUserName() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserName);
  }

  // Obtener email del usuario
  static Future<String?> getUserEmail() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_keyUserEmail);
  }

  // Recuperar contraseña (simulado - envía email guardado)
  static Future<String?> recoverPassword(String email) async {
    final prefs = await SharedPreferences.getInstance();
    final savedEmail = prefs.getString(_keyUserEmail);
    
    if (savedEmail == email) {
      // En una app real, aquí se enviaría un email
      // Por ahora, solo devolvemos la contraseña guardada
      return prefs.getString(_keyUserPassword);
    }
    
    return null;
  }
}