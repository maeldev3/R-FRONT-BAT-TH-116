import '../api/api_client.dart';
import '../models/client/client_model.dart';

class ClientRepository {
  final ApiClient apiService = ApiClient();

  Future<List<Client>> fetchClient() async {
    List<dynamic> data = await apiService.fetchClient();
    return data.map((user) => Client.fromJson(user)).toList();
  }
}
