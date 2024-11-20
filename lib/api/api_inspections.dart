import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';

class ApiInspections {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  // Future<void> createInspections(Map<String, dynamic> data) async {
  //   try {
  //     // final headers = await authService.getHeaders(); // Appel à AuthService
  //     final response = await http.post(
  //       Uri.parse('$apiUrl/inspections'),
  //       headers: {'Content-Type': 'application/json'},
  //       body: json.encode(data),
  //     );

  //     _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création du véhicule : $error');
  //   }
  // }

  // Future<void> createInspections(Map<String, dynamic> data) async {
  //   try {
  //     print('data $data');
  //     final uri = Uri.parse('$apiUrl/inspections');
  //     final headers = await authService.getHeaders();
  //     final response = await http.get(uri, headers: headers);
  //     _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création du véhicule : $error');
  //   }
  // }

  Future<void> createInspections(Map<String, dynamic> data) async {
    try {
      print('Données envoyées : $data');

      // Construire l'URI pour l'API des inspections
      final uri = Uri.parse('$apiUrl/inspections');

      // Récupérer les en-têtes d'authentification
      final headers = await authService.getHeaders();

      // Envoyer les données à l'API en utilisant la méthode POST
      final response = await http.post(
        uri,
        headers: headers,
        body:
            jsonEncode(data), // S'assurer que les données sont encodées en JSON
      );
      print('Statut de la réponse : ${response.statusCode}');
      print('Corps de la réponse : ${response.body}');

      // Vérifier si la réponse est réussie (statut 2xx)
      if (response.statusCode >= 200 && response.statusCode < 300) {
        _handleResponse(response); // Traiter la réponse si elle est réussie
      } else {
        // Si la réponse n'est pas réussie, extraire le message d'erreur
        String errorMessage =
            'Erreur lors de la création de l\'inspection : ${response.statusCode} - ${response.body}';
        throw Exception(errorMessage);
      }
    } catch (error) {
      // Afficher l'erreur dans la console pour le débogage
      print('Erreur : $error');

      // Relancer l'exception pour qu'elle soit gérée ailleurs si nécessaire
      throw Exception('Erreur lors de la création de l\'inspection : $error');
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

  // Récupérer toutes les inspections
  Future<List<dynamic>> fetchInspection() async {
    try {
      // Préparez l'URL de l'API
      final uri = Uri.parse('$apiUrl/inspections');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);
      print('response $response');
      // Vérifier le statut de la réponse HTTP
      if (response.statusCode == 201) {
        print('Réponse reçue : ${response.body}');

        // Traiter et renvoyer la réponse
        return _handleResponse(response);
      } else {
        // Gérer les erreurs HTTP autres que 200
        throw Exception(
            'Erreur lors de la récupération des Inspections. Statut : ${response.statusCode}');
      }
    } catch (error) {
      // Gérer les erreurs lors de l'envoi de la requête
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
