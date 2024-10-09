import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config.dart';

class ApiVehicle {
  // final String apiUrl = "http://localhost:8000/api/vehicules";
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

  // Récupérer tous les véhicules
  Future<List<dynamic>> fetchVehicles() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));
      final response = await http.get(Uri.parse('$apiUrl/vehicules'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des véhicules : $error');
    }
  }

  // Ajouter un véhicule
  Future<void> createVehicle(Map<String, dynamic> vehicleData) async {
    try {
      final response = await http.post(Uri.parse(apiUrl),
          headers: {"Content-Type": "application/json"},
          body: json.encode(vehicleData));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la création du véhicule : $error');
    }
  }

  // Mettre à jour un véhicule
  Future<void> updateVehicle(int id, Map<String, dynamic> vehicleData) async {
    try {
      final response = await http.put(Uri.parse('$apiUrl/$id'),
          headers: {"Content-Type": "application/json"},
          body: json.encode(vehicleData));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la mise à jour du véhicule : $error');
    }
  }

  // Supprimer un véhicule
  Future<void> deleteVehicle(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la suppression du véhicule : $error');
    }
  }
}
