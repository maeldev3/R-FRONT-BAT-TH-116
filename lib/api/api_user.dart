import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config.dart';

class ApiUser {
  // final String apiUrl = "http://localhost:8000/api/users";
  final String apiUrl = AppConfig.baseUrl;

  // Méthode pour gérer la réponse et les erreurs
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  // Récupérer tous les utilisateurs
  Future<List<dynamic>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/users'));
      return _handleResponse(response);
    } catch (error) {
      throw Exception(
          'Erreur lors de la récupération des utilisateurs : $error');
    }
  }

  // Ajouter un utilisateur
  Future<void> createUser(Map<String, dynamic> userData) async {
    try {
      final response = await http.post(Uri.parse(apiUrl),
          headers: {"Content-Type": "application/json"},
          body: json.encode(userData));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la création de l\'utilisateur : $error');
    }
  }

  // Mettre à jour un utilisateur
  Future<void> updateUser(int id, Map<String, dynamic> userData) async {
    try {
      final response = await http.put(Uri.parse('$apiUrl/$id'),
          headers: {"Content-Type": "application/json"},
          body: json.encode(userData));
      _handleResponse(response);
    } catch (error) {
      throw Exception(
          'Erreur lors de la mise à jour de l\'utilisateur : $error');
    }
  }

  // Supprimer un utilisateur
  Future<void> deleteUser(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      _handleResponse(response);
    } catch (error) {
      throw Exception(
          'Erreur lors de la suppression de l\'utilisateur : $error');
    }
  }
}
