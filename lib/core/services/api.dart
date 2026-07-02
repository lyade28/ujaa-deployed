import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../models/response.model.dart';
import '../security/httpClient.dart';

class Api {
  final String baseUrl;

  Api(this.baseUrl);

  Future<Response> get(String endpoint) async {
    final response = await client.get(Uri.parse('$baseUrl$endpoint'));
    return _handleResponse(response);
  }

  Future<Response> post(String endpoint, Map<String, dynamic> data) async {
    final response = await client.post(
      Uri.parse('$baseUrl$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  Future<Response> patch(String endpoint, Map<String, dynamic> data) async {
    final response = await client.patch(
      Uri.parse('$baseUrl$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  Future<Response> put(String endpoint, Map<String, dynamic> data) async {
    final response = await client.put(
      Uri.parse('$baseUrl$endpoint'),
      headers: {'Content-Type': 'application/json'},
      body: json.encode(data),
    );
    return _handleResponse(response);
  }

  Future<Response> delete(String endpoint) async {
    final response = await client.delete(Uri.parse('$baseUrl$endpoint'));
    return _handleResponse(response);
  }

  Response _handleResponse(http.Response response) {
    if (response.statusCode != 500) {
      try {
        final Map<String, dynamic> jsonData = json.decode(response.body);
        return Response.fromJson(jsonData);
      } catch (e) {
        throw Exception('Failed to parse response: $e');
      }
    } else {
      throw Exception(
          'An unexpected error has occurred : ${response.statusCode} ${response.body}');
    }
  }
}
