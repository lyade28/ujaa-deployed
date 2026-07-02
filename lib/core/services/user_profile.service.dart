import '../../models/response.model.dart';
import 'api.service.dart';

/// Même endpoint utilisateur que l’app agent (`/users/curent/:login`).
class UserProfileService {
  late final ApiService apiService = ApiService('');

  Future<Response> currentUser(String login) async {
    return await apiService.get('/users/curent/$login');
  }
}
