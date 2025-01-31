import '../../config.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiModelMarque {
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
  Future<List<dynamic>> fetchModelVehicule() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));
      final response = await http.get(Uri.parse('$apiUrl/models'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }

  Future<List<dynamic>> fetchModelsByBrand(id) async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));
      final response = await http.get(Uri.parse('$apiUrl/models/${id}'));
      print('response ${response.body}');
      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }

  // Future<List<dynamic>> fetchAllModelsByBrandId(id) async {
  //   try {
  //     // final response = await http.get(Uri.parse(apiUrl));
  //     final response = await http.get(Uri.parse('$apiUrl/models/brand/${id}'));
  //     print('response ${response.body}');
  //     return _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la récupération des brands : $error');
  //   }
  // }

  Future<List<dynamic>> fetchAllModelsByBrandId(id) async {
    try {
      print('🔎 Appel API : $apiUrl/models/brand/$id'); // Vérifie l'URL
      final response = await http.get(Uri.parse('$apiUrl/models/brand/$id'));

      print('📩 Réponse brute : ${response.body}'); // Vérifie la réponse reçue

      return _handleResponse(response);
    } catch (error) {
      throw Exception('❌ Erreur lors de la récupération des modèles : $error');
    }
  }
}
