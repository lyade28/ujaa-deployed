import 'dart:async';
import 'package:http/http.dart';
import 'package:http_interceptor/models/interceptor_contract.dart';

import '../services/jwt.service.dart';

class HttpInterceptor implements InterceptorContract {
  final JwtService _jwtService = JwtService();

  @override
  Future<BaseRequest> interceptRequest({required BaseRequest request}) async {
    final token = await _jwtService.getToken();
    final isValid = await _jwtService.isValidToken();
    if (token != null && isValid) {
      request.headers['Authorization'] = 'Bearer $token';
    }
    request.headers['Accept-Language'] = 'fr';
    return request;
  }

  @override
  Future<BaseResponse> interceptResponse({required BaseResponse response}) async {
    return response;
  }

  @override
  FutureOr<bool> shouldInterceptRequest() {
    return true;
  }

  @override
  FutureOr<bool> shouldInterceptResponse() {
    return true;
  }
}
