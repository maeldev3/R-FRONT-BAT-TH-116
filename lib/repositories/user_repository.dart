import '../api/api_user.dart';
import '../models/user_model.dart';

class UserRepository {
  final ApiUser apiService = ApiUser();

  Future<List<User>> fetchUsers() async {
    List<dynamic> data = await apiService.fetchUsers();
    return data.map((user) => User.fromJson(user)).toList();
  }

  Future<void> deleteUser(userId) async {
    await apiService.deleteUser(userId);
  }
}
