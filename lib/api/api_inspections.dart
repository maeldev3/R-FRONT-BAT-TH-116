import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';
import 'package:mime/mime.dart'; //
import 'package:http_parser/http_parser.dart';
import 'dart:io';

class ApiInspections {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  Future<void> createInspections(Map<String, dynamic> data) async {
    try {
      // final headers = await authService.getHeaders(); // Appel à AuthService
      final response = await http.post(
        Uri.parse('$apiUrl/inspections'),
        headers: {'Content-Type': 'application/json'},
        body: json.encode(data),
      );

      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la création du véhicule : $error');
    }
  }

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
  Future<List<dynamic>> fetchInspection() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));
      final response = await http.get(Uri.parse('$apiUrl/inspections'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception(
          'Erreur lors de la récupération des Inspections : $error');
    }
  }

  // Mettre à jour un véhicule
  Future<void> updateInspection(
      int id, Map<String, dynamic> vehicleData) async {
    try {
      final response = await http.put(Uri.parse('$apiUrl/$id'),
          headers: {"Content-Type": "application/json"},
          body: json.encode(vehicleData));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la mise à jour du Inspections : $error');
    }
  }

  // Supprimer un véhicule
  Future<void> deleteInspection(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/$id'));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la suppression du Inspections : $error');
    }
  }
}
