import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../config.dart';
import 'package:mime/mime.dart';
import '../../config.dart';
import '../auth_service.dart';

class GaragesService {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  Future<List<dynamic>> myGarages() async {
    try {
      final uri = Uri.parse('$apiUrl/garages/user');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // Traiter la réponse
      return _handleResponse(response);

      // } else {
      //   throw Exception("Failed to load garages: ${response.statusCode}");
      // }
    } catch (e) {
      throw Exception("Error fetching garages: $e");
    }
  }

  // Future<void> fetchFilteredGarages(Map<String, dynamic> filters,
  //     List<int>? filterMotif, List<int>? filterServiceIds) async {
  //   // Créer un corps de requête JSON
  //   Map<String, dynamic> body = {
  //     'filters': filters,
  //     'motif_id': filterMotif != null ? json.encode(filterMotif) : null,
  //     'service_id':
  //         filterServiceIds != null ? json.encode(filterServiceIds) : null,
  //   };

  //   // Envoyer une requête POST à l'API
  //   try {
  //     final uri =
  //         Uri.parse('$apiUrl/garages/filter').replace(queryParameters: body);

  //     final headers = await authService.getHeaders();

  //     final response = await http.get(uri, headers: headers);

  //     return _handleResponse(response);

  //   } catch (e) {
  //     // Gérer les erreurs de requête
  //     print('Erreur de requête: $e');
  //   }
  // }
  // Fonction pour récupérer les garages filtrés

  Future<List<dynamic>> fetchFilteredGarages(
      Map<String, String> filters,
      List<int>? filterMotif,
      List<int>? filterServiceIds,
      List<int>? selectedVehicleIds,
      List<int>? brandIds,
      List<int>? modelIds,
      double lat,
      double long,
      int distance) async {
    Map<String, String> queryParameters = {
      'speciality': filters['speciality'] ?? '',
      'motif_id': json.encode(filterMotif ?? []),
      'service_id': json.encode(filterServiceIds ?? []),
      'type_vehicule_id': json.encode(selectedVehicleIds ?? []),
      'brand_id': json.encode(brandIds ?? []),
      'model_id': json.encode(modelIds ?? []),
      'latitude': json.encode(lat),
      'longitude': json.encode(long),
      'max_distance': json.encode(distance),

      // 'latitude': (lat ?? 0.0).toString(),
      // 'longitude': (long ?? 0.0).toString(),
      // 'distance': (distance ?? 0).toString(),
      // 'code_postal': filters['code_postal'] ?? '',
    };

    try {
      // Construire l'URL avec les paramètres de la requête

      final uri = Uri.parse('$apiUrl/garages/filters')
          .replace(queryParameters: queryParameters);

      print('uri $uri');
      // final uri =
      //     Uri.parse('$apiUrl/garages/filter?${queryParameters.join('&')}');

      // Récupérer les en-têtes avec le token d'authentification
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      return _handleResponse(response);
    } catch (e) {
      // Gérer les erreurs de requête
      print('Api Erreur de requête: $e');
      throw Exception('Api Erreur lors de la récupération des garages.');
    }
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  // Méthode pour récupérer les véhicules
  // Future<List<dynamic>> fetchAllGarages() async {
  //   try {
  //     // Préparez l'
  //     //URL de l'API
  //     final uri = Uri.parse('$apiUrl/garages/all');

  //     // Récupérer les en-têtes avec le token
  //     final headers = await authService.getHeaders();

  //     // Envoyer la requête GET avec les en-têtes
  //     final response = await http.get(uri, headers: headers);

  //     // Traiter la réponse
  //     return _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la récupération des véhicules : $error');
  //   }
  // }

  // Future<List<dynamic>> fetchAllGarages() async {
  //   try {
  //     // Préparer l'URL de l'API
  //     final uri = Uri.parse('$apiUrl/garages/all');

  //     // Récupérer les en-têtes avec le token
  //     final headers = await authService.getHeaders();

  //     // Effectuer la requête GET avec les en-têtes
  //     final response = await http.get(uri, headers: headers);
  //     // Print the status code and body of the response for debugging
  //     print('Response Status Code: ${response.statusCode}');
  //     print('Response Body: ${response.body}');

  //     if (response.statusCode == 200 || response.statusCode == 201) {
  //       // List<dynamic> jsonResponse = json.decode(response.body);

  //       // if (jsonResponse.isEmpty) {
  //       //   return []; // Retourner une liste vide si aucune donnée
  //       // }
  //       return json.decode(response.body);
  //       // return jsonResponse.map((garage) => Garage.fromJson(garage)).toList();
  //     } else {
  //       throw Exception("Failed to load garages: ${response.statusCode}");
  //     }
  //   } catch (e) {
  //     throw Exception("Error fetching garages: $e");
  //   }
  // }

  Future<List<Garage>> fetchAllGarages() async {
    try {
      // Préparer l'URL de l'API
      final uri = Uri.parse('$apiUrl/garages/all');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Effectuer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);
      // Print the status code and body of the response for debugging
      print('Response Status Code: ${response.statusCode}');
      print('Response Body: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }
        // return json.decode(response.body);
        return jsonResponse.map((garage) => Garage.fromJson(garage)).toList();
      } else {
        throw Exception("Failed to load garages: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching garages: $e");
    }
  }

  Future<void> createNewGarage(
      Map<String, dynamic> garageData, List<File> selectedImages) async {
    try {
      final uri = Uri.parse('$apiUrl/garages');
      var request = http.MultipartRequest('POST', uri);

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();
      request.headers.addAll(headers); // Ajouter les en-têtes à la requête

      // Ajout des champs de garage
      garageData.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // Ajout des images
      for (var file in selectedImages) {
        // Détermination du type MIME
        final mimeType = lookupMimeType(file.path) ?? 'image/*';

        request.files.add(
          await http.MultipartFile.fromPath(
            'images',
            file.path,
            contentType: MediaType.parse(mimeType),
          ),
        );
      }

      // Envoi de la requête
      final response = await request.send();

      // Gérer la réponse
      if (response.statusCode == 201) {
        final responseData = await http.Response.fromStream(response);
        print('Garage créé avec succès : ${responseData.body}');
      } else {
        final responseData = await http.Response.fromStream(response);
        throw Exception('${responseData.body}');
      }
    } catch (error) {
      throw Exception('Erreur lors de la création du garage : $error');
    }
  }

  Future<Garage> getGarageById(int garageId) async {
    final uri = Uri.parse('$apiUrl/garages/$garageId');
    final headers = await authService.getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      return Garage.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load garage');
    }
  }
}
