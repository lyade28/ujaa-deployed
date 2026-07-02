import 'package:jwt_decoder/jwt_decoder.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../models/user.model.dart';

class JwtService {
  static const String _tokenKey = 'auth_token';

  Future<void> setToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_tokenKey, token);
  }

  Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_tokenKey);
  }

  Future<User?> getCurrentUser() async {
    final decoded = await getDecodedToken();
    if (decoded != null) {
      return User.fromJson(decoded['user']);
    }
    return null;
  }

  Future<String?> getSubject() async {
    final decoded = await getDecodedToken();
    if (decoded != null) {
      return decoded['sub'];
    }
    return null;
  }

  Future<Map<String, dynamic>?> getDecodedToken() async {
    final token = await getToken();

    if (token == null) {
      return null;
    }
    try {
      return JwtDecoder.decode(token);
    } catch (e) {
      print('Erreur de décodage du token: $e');
      return null;
    }
  }

  Future<bool> isValidToken() async {
    final token = await getToken();
    if (token == null) {
      return false;
    }
    return !JwtDecoder.isExpired(token);
  }

  Future<bool> isExpiredToken() async {
    final token = await getToken();
    if (token == null) {
      return true;
    }

    try {
      final expirationDate = JwtDecoder.getExpirationDate(token);
      return expirationDate.isBefore(DateTime.now());
    } catch (e) {
      return true;
    }
  }

  Future<void> removeToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_tokenKey);
  }
}
