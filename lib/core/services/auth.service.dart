import 'package:shared_preferences/shared_preferences.dart';

import '../../models/authenticate.model.dart';
import '../../models/response.model.dart';
import '../../models/user.model.dart';
import 'api.service.dart';
import 'jwt.service.dart';
import 'user_profile.service.dart';

class AuthService {
  static const _resource = '/auth';

  late final apiService = ApiService('');

  late final jwtService = JwtService();

  late final userProfileService = UserProfileService();

  Future<Response> authenticated(String data) async {
    return await apiService.get(
        '$_resource/authenticate?login=${data.replaceFirst('+', '')}');
  }

  Future<Response> authenticate(Map<String, dynamic> data) async {
    final response = await apiService.post('$_resource/authenticate', data);

    if (response.status?.compareTo('OK') == 0) {
      await jwtService.setToken(
          Authenticate.fromJson(response.payload).token);
      await userInformations(await jwtService.getSubject());
    }

    return response;
  }

  Future<User?> userInformations(String? sub) async {
    if (sub != null) {
      Response resp = await userProfileService.currentUser(sub);
      if (resp.status?.compareTo('OK') == 0) {
        User user = User.fromJson(resp.payload);
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString('phone', user.phone.toString());
        await prefs.setString('firstname', user.firstname.toString());
        await prefs.setString('lastname', user.lastname.toString());
        return user;
      }
    }
    return null;
  }

  Future<Response> initRegister(Map<String, dynamic> data) async {
    return await apiService.post('$_resource/init-register', data);
  }

  Future<Response> validOtp(Map<String, dynamic> data) async {
    return await apiService.post('$_resource/check-otp', data);
  }

  Future<Response> completRegister(Map<String, dynamic> data) async {
    final response =
        await apiService.post('$_resource/complet-register', data);
    if (response.status?.compareTo('OK') == 0) {
      await jwtService.setToken(
          Authenticate.fromJson(response.payload).token);
    }

    return response;
  }

  Future<Response> forgetPassword(Map<String, dynamic> data) async {
    return await apiService.post('$_resource/forget-password', data);
  }

  Future<Response> resetPassword(Map<String, dynamic> data) async {
    return await apiService.post('$_resource/reset-password', data);
  }
}
