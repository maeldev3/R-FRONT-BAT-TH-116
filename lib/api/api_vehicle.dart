import 'dart:convert';
import 'package:automoto/models/vehicle.dart';
import 'package:automoto/screens/auth/login_screen.dart';
import 'package:automoto/screens/chat/immatriculation/login_immatriculation.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';
import 'package:mime/mime.dart'; // Ajoutez cette dépendance dans votre pubspec.yaml
import 'package:http_parser/http_parser.dart';
import 'dart:io'; // Ajoutez ceci si ce n'est pas déjà fait

class ApiVehicle {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  // Méthode pour vérifier si l'immatriculation existe déjà
  // Future<bool> checkImmatriculationExist(String immatriculation) async {
  //   final uri = Uri.parse('$apiUrl/vehicules/check-immatriculation');
  //   // Récupérer les en-têtes d'authentification
  //   final headers = await authService.getHeaders();
  //   // Envoyer les données à l'API en utilisant la méthode POST
  //   final response = await http.post(
  //     uri,
  //     headers: headers,
  //     body: jsonEncode({'immatriculation': immatriculation}),
  //   );

  //   if (response.statusCode == 200) {
  //     final data = json.decode(response.body);
  //     return data['exists'] ??
  //         false; // Supposons que la réponse soit { "exists": true }
  //   } else {
  //     throw Exception('Erreur de connexion à l\'API');
  //   }
  // }

  Future<bool> checkImmatriculationExist(String immatriculation) async {
    final uri = Uri.parse('$apiUrl/chat/conversation-messages-registration');

    // Récupérer les en-têtes d'authentification
    final headers = await authService.getHeaders();

    // Envoyer les données à l'API
    final response = await http.post(
      uri,
      headers: headers,
      body: jsonEncode({'immatriculation': immatriculation}),
    );

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      // return data['exists'] == true ? true ? false;
      return data['exists'] == true ? true : false;
    } else {
      throw Exception('Erreur de connexion à l\'API');
    }
  }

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

  Future<bool> loginImmatriculation(String imat) async {
    final uri = Uri.parse('$apiUrl/vehicules/$imat/switch-connection');

    // Récupérer les en-têtes d'authentification
    final headers = await authService.getHeaders();

    // Envoyer les données à l'API en utilisant la méthode POST
    final response = await http.post(
      uri,
      headers: headers,
    );

    if (response.statusCode == 201) {
      return true; // Success
    } else {
      // Décoder le message d'erreur (si disponible)
      final error = jsonDecode(response.body);
      throw Exception(
          'Erreur : ${error['message'] ?? 'Failed to create save search'}');
    }
  }

// // Première méthode : envoyer une requête POST pour une immatriculation
//   Future<http.Response> loginImmatriculation(String imat) async {
//     final uri = Uri.parse('$apiUrl/$imat/switch-connection');

//     // Récupérer les en-têtes d'authentification
//     final headers = await authService.getHeaders();

//     // Envoyer les données à l'API en utilisant la méthode POST
//     final response = await http.post(
//       uri,
//       headers: headers,
//     );

//     if (response.statusCode == 201) {
//       return response; // Retourner la réponse complète
//     } else {
//       // Décoder le message d'erreur (si disponible)
//       final error = jsonDecode(response.body);
//       throw Exception(
//           'Erreur : ${error['message'] ?? 'Failed to create save search'}');
//     }
//   }

  Future<List<dynamic>> fetchImmatriculation() async {
    try {
      final uri = Uri.parse('$apiUrl/vehicules/immatriculation');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // Traiter la réponse
      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des brands : $error');
    }
  }

  Future<void> createVehicle(
      Map<String, dynamic> vehicleData, List<File> _selectedImages) async {
    try {
      var uri = Uri.parse('$apiUrl/vehicules');
      var request = http.MultipartRequest('POST', uri);

      // Ajout des en-têtes avec le token
      final headers = await authService.getHeaders();
      request.headers.addAll(headers);

      // Ajout des champs de texte
      vehicleData.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      for (var file in _selectedImages) {
        final mimeType = lookupMimeType(file.path) ?? 'image/*';
        request.files.add(
          await http.MultipartFile.fromPath(
            'images[]', // Utilisez 'images[]' pour indiquer un tableau d'images si l'API attend un tableau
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
        print('Véhicule créé avec succès : ${responseData.body}');
      } else {
        final responseData = await http.Response.fromStream(response);
        throw Exception(
            'Erreur lors de la création du véhicule : ${responseData.body}');
      }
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

  // Méthode pour récupérer les véhicules
  Future<List<dynamic>> fetchVehicles() async {
    try {
      // Préparez l'
      //URL de l'API
      final uri = Uri.parse('$apiUrl/vehicules/last');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // Traiter la réponse
      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des véhicules : $error');
    }
  }

  // Méthode pour récupérer les véhicules
  Future<List<dynamic>> fetchVehiclesunchecked() async {
    try {
      // Préparez l'URL de l'API
      final uri = Uri.parse('$apiUrl/vehicules/unchecked');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();

      // Envoyer la requête GET avec les en-têtes
      final response = await http.get(uri, headers: headers);

      // Traiter la réponse
      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des véhicules : $error');
    }
  }

  Future<List<dynamic>> fetchallVehicles() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));

      final uri = Uri.parse('$apiUrl/vehicules');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();
      final response = await http.get(uri, headers: headers);

      // final response = await http.get(Uri.parse('$apiUrl/vehicules'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des véhicules : $error');
    }
  }

  Future<List<dynamic>> fetchallVehiclesinpection() async {
    try {
      // final response = await http.get(Uri.parse(apiUrl));

      final uri = Uri.parse('$apiUrl/vehicules/inspections');

      // Récupérer les en-têtes avec le token
      final headers = await authService.getHeaders();
      final response = await http.get(uri, headers: headers);

      // final response = await http.get(Uri.parse('$apiUrl/vehicules'));

      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des véhicules : $error');
    }
  }

  Future<List<dynamic>> fetchallVehiclesStatus(String item) async {
    try {
      // Construct the correct API URL with parameter interpolation
      final uri = Uri.parse('$apiUrl/vehicules/status=$item');

      // Retrieve headers with the token
      final headers = await authService.getHeaders();

      // Send the GET request
      final response = await http.get(uri, headers: headers);

      // Check if the response is successful (status code 200)
      if (response.statusCode == 200) {
        // Handle the response and return data
        return _handleResponse(response);
      } else {
        // If response status is not OK, throw an exception with the error
        throw Exception(
            'Failed to load vehicles status: ${response.statusCode}');
      }
    } catch (error) {
      // Catch and throw any errors during the API request
      throw Exception('Error fetching vehicle status: $error');
    }
  }

  Future<Vehicule> getVehicleById(int vehicleId) async {
    final uri = Uri.parse('$apiUrl/vehicules/$vehicleId');

    final headers = await authService.getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      return Vehicule.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load client');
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
