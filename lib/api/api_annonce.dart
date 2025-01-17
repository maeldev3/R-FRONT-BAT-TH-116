import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/annonces_response.dart';
import 'package:automoto/services/auth_service.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../models/annonce.dart';
import '../../config.dart';

class AnnonceApiService {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  // Future<http.Response> saveSearche(Map<String, dynamic> data) async {
  //   final uri = Uri.parse('$apiUrl/saved-searches');

  //   // Récupérer les en-têtes d'authentification
  //   final headers = await authService.getHeaders();

  //   // Envoyer les données à l'API en utilisant la méthode POST
  //   final response = await http.post(
  //     uri,
  //     headers: headers,
  //     body: jsonEncode(data),
  //   );

  //   if (response.statusCode == 201) {
  //     return jsonDecode(response.body);
  //   } else {
  //     throw Exception('Failed to create save searche');
  //   }
  // }

  Future<http.Response> saveSearche(Map<String, dynamic> data) async {
    final uri = Uri.parse('$apiUrl/saved-searches');

    // Récupérer les en-têtes d'authentification
    final headers = await authService.getHeaders();

    // Envoyer les données à l'API en utilisant la méthode POST
    final response = await http.post(
      uri,
      headers: headers,
      body: jsonEncode(data),
    );

    if (response.statusCode == 201) {
      return response; // Retourner la réponse complète
    } else {
      throw Exception('Failed to create save searche');
    }
  }

  Future<void> sendAnnonce(
      Map<String, dynamic> data, List<File> _selectedImages) async {
    try {
      var uri = Uri.parse('$apiUrl/annonces/store');

      var request = http.MultipartRequest('POST', uri);
      final headers = await authService.getHeaders();
      request.headers.addAll(headers);

      data.forEach((key, value) {
        if (value is List) {
          for (var i = 0; i < value.length; i++) {
            final item = value[i];
            if (item is Map) {
              item.forEach((subKey, subValue) {
                request.fields['$key[$i][$subKey]'] = subValue.toString();
              });
            }
          }
        } else {
          request.fields[key] = value.toString();
        }
      });

      // Ajout des fichiers d'image
      for (var file in _selectedImages) {
        final mimeType = lookupMimeType(file.path) ?? 'image/*';
        request.files.add(
          await http.MultipartFile.fromPath(
            'images[]',
            file.path,
            contentType: MediaType.parse(mimeType),
          ),
        );
      }

      final response = await request.send();
      // print('Code de statut de la réponse : ${response.statusCode}');

      if (response.statusCode == 201) {
        final responseData = await http.Response.fromStream(response);
        // print('Annonce créée avec succès : ${responseData.body}');
      } else {
        final responseData = await http.Response.fromStream(response);
        // print('Erreur API : ${responseData.body}');
        throw Exception(
            'Erreur lors de la création du véhicule : ${responseData.body}');
      }
    } catch (error) {
      print('Erreur lors de l\'envoi : $error');
      throw Exception('Erreur lors de la création du véhicule : $error');
    }
  }

  Future<List<Annonce>> fetchAnnonces() async {
    try {
      // final response = await http.get(Uri.parse('$apiUrl/annonces'));
      final uri = Uri.parse('$apiUrl/annonces');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);

        return data
            .map((json) => Annonce.fromJson(json))
            .toList(); // Convert List<dynamic> to List<Annonce>
      } else {
        throw Exception('Failed to load annonces');
      }
    } catch (e) {
      throw Exception('Error fetching annonces: $e');
    }
  }

  Future<AnnoncesResponse> fetchfilterAnnonces(
      Map<String, String> filters) async {
    try {
      // Construire l'URL avec les filtres
      final uri = Uri.parse('$apiUrl/annonces/filter')
          .replace(queryParameters: filters);

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      if (response.statusCode == 200) {
        // Décoder la réponse JSON
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        // Vérifier si la clé 'annonces' est présente
        if (jsonResponse.containsKey('annonces')) {
          // Créer et retourner un objet AnnoncesResponse
          return AnnoncesResponse.fromJson(jsonResponse);
        } else {
          throw Exception('La clé "annonces" n\'existe pas dans la réponse.');
        }
      } else {
        throw Exception('Erreur lors du chargement des annonces.');
      }
    } catch (e) {
      throw Exception('Erreur lors de la récupération des annonces: $e');
    }
  }

  // Future<AnnoncesResponse> fetchfilterAnnonces() async {
  //   try {
  //     final uri = Uri.parse('$apiUrl/annonces/filter');

  //     // Récupérer les en-têtes avec le token
  //     final headers = await authService.getHeaders();

  //     // Envoyer la requête GET avec les en-têtes
  //     final response = await http.get(uri, headers: headers);
  //     print('response ${response.body}');

  //     if (response.statusCode == 200) {
  //       // Décoder la réponse JSON
  //       final Map<String, dynamic> jsonResponse = json.decode(response.body);

  //       // Vérifier si la clé 'annonces' est présente
  //       if (jsonResponse.containsKey('annonces')) {
  //         // Créer et retourner un objet AnnoncesResponse
  //         return AnnoncesResponse.fromJson(jsonResponse);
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

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  Future<Annonce> createAnnonce(Annonce annonce) async {
    final uri = Uri.parse('$apiUrl/annonces');

    // Récupérer les en-têtes d'authentification
    final headers = await authService.getHeaders();

    // Envoyer les données à l'API en utilisant la méthode POST
    final response = await http.post(
      uri,
      headers: headers,
      body: jsonEncode(
          annonce), // S'assurer que les données sont encodées en JSON
    );

    // final response = await http.post(
    //   Uri.parse('$apiUrl/annonces'),
    //   headers: {'Content-Type': 'application/json'},
    //   body: jsonEncode(annonce.toJson()),
    // );

    if (response.statusCode == 201) {
      return Annonce.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create annonce');
    }
  }

  // More CRUD methods (update, delete) can be added here
}
