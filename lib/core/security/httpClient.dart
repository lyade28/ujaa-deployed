import 'package:http/http.dart' as http;
import 'package:http_interceptor/http_interceptor.dart';

import 'httpInterceptor.dart';

final http.Client client = InterceptedClient.build(
  interceptors: [HttpInterceptor()],
);
