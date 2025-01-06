import 'dart:convert';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/models/annonce_search_response.dart';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';

class ApiMysearch {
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

  // Récupérer tous les véhicules
  Future<List<dynamic>> fetchRMySearch() async {
    try {
      final uri = Uri.parse('$apiUrl/recent-view?all=true');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // final response = await http.get(Uri.parse(apiUrl));
      // final response = await http.get(Uri.parse('$apiUrl/recent-view'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception(
          'Erreur lors de la récupération des recent view : $error');
    }
  }

  Future<List<dynamic>> fetchMysearchAll() async {
    try {
      final uri = Uri.parse('$apiUrl/recent-view/search?all=true');
      final headers = await authService.getHeaders();

      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final body = json.decode(response.body);
        return body; // Assurez-vous que la structure correspond
      } else {
        throw Exception(
            'Erreur serveur : ${response.statusCode} ${response.reasonPhrase}');
      }
    } catch (error) {
      throw Exception('Erreur lors de la récupération des données : $error');
    }
  }

  // Future<AnnonceSearchResponse> fetchMysearch() async {
  //   try {
  //     // Construire l'URL avec les filtres
  //     final uri = Uri.parse('$apiUrl/recent-view/search');

  //     // Récupérer les en-têtes avec le token
  //     final headers = await authService.getHeaders();

  //     // Envoyer la requête GET avec les en-têtes
  //     final response = await http.get(uri, headers: headers);

  //     if (response.statusCode == 200) {
  //       // Décoder la réponse JSON
  //       final Map<String, dynamic> jsonResponse = json.decode(response.body);
  //       print('jsonResponse $jsonResponse');
  //       // Vérifier si la clé 'annonces' est présente
  //       if (jsonResponse.containsKey('annonce')) {
  //         // Créer et retourner un objet AnnoncesResponse
  //         return AnnonceSearchResponse.fromJson(jsonResponse);
  //       } else {
  //         throw Exception('La clé "annonces" n\'existe pas dans la réponse.');
  //       }
  //     } else {
  //       throw Exception('Erreur lors du chargement des annonces.');
  //     }
  //   } catch (e) {
  //     throw Exception('Erreur lors de la récupération des annonces: $e');
  //   }
  // }
}
