import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';

class ApiClient {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  // Récupérer tous les utilisateurs
  Future<List<dynamic>> fetchClient() async {
    try {
      final uri = Uri.parse('$apiUrl/customer/without-pagination');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // final response = await http.get(Uri.parse('$apiUrl/customer'));
      return _handleResponse(response);
    } catch (error) {
      throw Exception(
          'Erreur lors de la récupération des utilisateurs : $error');
    }
  }
}
