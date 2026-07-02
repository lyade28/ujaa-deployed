import '../../models/response.model.dart';
import 'api.dart';

class ApiService extends Api {
  final String endpoint;

  ApiService(this.endpoint) : super('https://api.ujaamobility.net/api/v1');

  Future<Response> list() async {
    return await get(endpoint);
  }

  Future<Response> find(String id) async {
    return await get('$endpoint/$id');
  }

  Future<Response> add(Map<String, dynamic> data) async {
    return await post(endpoint, data);
  }

  Future<Response> update(String id, Map<String, dynamic> data) async {
    return await patch('$endpoint/$id', data);
  }

  Future<Response> remove(String id) async {
    return await delete('$endpoint/$id');
  }
}
