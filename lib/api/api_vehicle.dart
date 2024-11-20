import 'dart:convert';
import 'package:automoto/models/vehicle.dart';
import 'package:automoto/screens/auth/login_screen.dart';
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

// Méthode pour créer un véhicule
  // Future<void> createVehicle(
  //     Map<String, dynamic> vehicleData, List<File> _selectedImages) async {
  //   try {
  //     var uri = Uri.parse('$apiUrl/vehicules');
  //     var request = http.MultipartRequest('POST', uri);

  //     // Ajout des en-têtes avec le token
  //     final headers = await authService.getHeaders();
  //     request.headers.addAll(headers);

  //     // Ajout des champs de texte
  //     vehicleData.forEach((key, value) {
  //       request.fields[key] = value.toString();
  //     });

  //     // Ajout des images avec le bon type de contenu
  //     for (var file in _selectedImages) {
  //       final mimeType = lookupMimeType(file.path) ?? 'image/*';
  //       request.files.add(
  //         await http.MultipartFile.fromPath(
  //           'images',
  //           file.path,
  //           contentType: MediaType.parse(mimeType),
  //         ),
  //       );
  //     }

  //     // Envoi de la requête
  //     final response = await request.send();

  //     // Gérer la réponse
  //     if (response.statusCode == 201) {
  //       final responseData = await http.Response.fromStream(response);
  //       print('Véhicule créé avec succès : ${responseData.body}');
  //     } else {
  //       final responseData = await http.Response.fromStream(response);
  //       throw Exception(
  //           'Erreur lors de la création du véhicule : ${responseData.body}');
  //     }
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création du véhicule : $error');
  //   }
  // }

  // Future<void> createVehicle(
  //     Map<String, dynamic> vehicleData, List<File> _selectedImages) async {
  //   try {
  //     var uri = Uri.parse('$apiUrl/vehicules');
  //     var request = http.MultipartRequest('POST', uri);

  //     // Ajout des champs de texte
  //     vehicleData.forEach((key, value) {
  //       request.fields[key] = value.toString();
  //     });

  //     // Ajout des images avec le bon type de contenu
  //     for (var file in _selectedImages) {
  //       final mimeType = lookupMimeType(file.path) ?? 'image/*';
  //       // final mimeParts = mimeType.split('/');

  //       request.files.add(
  //         await http.MultipartFile.fromPath(
  //           'images',
  //           file.path,
  //           contentType: MediaType.parse(mimeType), // Utiliser la méthode parse
  //         ),
  //       );
  //     }

  //     // Envoi de la requête
  //     final response = await request.send();

  //     // Gérer la réponse
  //     if (response.statusCode == 201) {
  //       final responseData = await http.Response.fromStream(response);
  //       print('Véhicule créé avec succès : ${responseData.body}');
  //     } else {
  //       final responseData = await http.Response.fromStream(response);
  //       throw Exception(
  //           'Erreur lors de la création du véhicule 1 : ${responseData.body}'); // Utilisez le corps de la réponse pour plus d'informations
  //     }
  //   } catch (error) {
  //     // Renvoie l'erreur pour un traitement ultérieur
  //     throw Exception('Erreur lors de la création du véhicule : $error');
  //   }
  // }

  // Créer un nouveau véhicule
  // Future<void> createVehicle(Map<String, dynamic> vehicleData) async {
  // try {
  //   // final headers = await authService.getHeaders(); // Appel à AuthService
  //   final response = await http.post(
  //     Uri.parse('$apiUrl/vehicules'),
  //     headers: {'Content-Type': 'application/json'},
  //     body: json.encode(vehicleData),
  //   );

  //   _handleResponse(response);
  // } catch (error) {
  //   throw Exception('Erreur lors de la création du véhicule : $error');
  // }
  // }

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
  // Future<List<dynamic>> fetchVehicles() async {
  //   try {
  //     // final response = await http.get(Uri.parse(apiUrl));
  //     final response = await http.get(Uri.parse('$apiUrl/vehicules/last'));

  //     return _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la récupération des véhicules : $error');
  //   }
  // }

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
  // Future<List<dynamic>> fetchallVehicleschecked() async {
  //   try {
  //     // final response = await http.get(Uri.parse(apiUrl));

  //     final uri = Uri.parse('$apiUrl/vehicules/checked');

  //     // Récupérer les en-têtes avec le token
  //     final headers = await authService.getHeaders();
  //     final response = await http.get(uri, headers: headers);

  //     // final response = await http.get(Uri.parse('$apiUrl/vehicules'));

  //     return _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la récupération des véhicules : $error');
  //   }
  // }

  // Future<List<dynamic>> fetchallVehiclesRepared() async {
  //   try {
  //     // final response = await http.get(Uri.parse(apiUrl));

  //     final uri = Uri.parse('$apiUrl/vehicules/repared');

  //     // Récupérer les en-têtes avec le token
  //     final headers = await authService.getHeaders();
  //     final response = await http.get(uri, headers: headers);

  //     // final response = await http.get(Uri.parse('$apiUrl/vehicules'));

  //     return _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la récupération des véhicules : $error');
  //   }
  // }

  // Future<List<dynamic>> fetchallVehiclesVente() async {
  //   try {
  //     // final response = await http.get(Uri.parse(apiUrl));

  //     final uri = Uri.parse('$apiUrl/vehicules/vente');

  //     // Récupérer les en-têtes avec le token
  //     final headers = await authService.getHeaders();
  //     final response = await http.get(uri, headers: headers);

  //     // final response = await http.get(Uri.parse('$apiUrl/vehicules'));

  //     return _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la récupération des véhicules : $error');
  //   }
  // }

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

  // Future<List<Vehicle>> fetchallVehiclesStatus(String item) async {
  //   try {
  //     final response = await http.get(
  //       Uri.parse(
  //           '$apiUrl/vehicules/status=$item'), // Correct the URL formatting
  //       headers: await authService.getHeaders(),
  //     );

  //     if (response.statusCode == 200) {
  //       // Handle your response here
  //       return _handleResponse(response);
  //     } else {
  //       throw Exception('Failed to load vehicles');
  //     }
  //   } catch (error) {
  //     throw Exception('Error fetching vehicles: $error');
  //   }
  // }

  Future<Vehicle> getVehicleById(int vehicleId) async {
    final uri = Uri.parse('$apiUrl/vehicules/$vehicleId');

    final headers = await authService.getHeaders();
    final response = await http.get(uri, headers: headers);

    if (response.statusCode == 200) {
      return Vehicle.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load client');
    }
  }

  // Récupérer tous les véhicules
  // Future<List<dynamic>> fetchallVehicles() async {
  //   try {
  //     // final response = await http.get(Uri.parse(apiUrl));
  //     final response = await http.get(Uri.parse('$apiUrl/vehicules'));

  //     return _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la récupération des véhicules : $error');
  //   }
  // }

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
  // Future<String?> getToken() async {
  //   final prefs = await SharedPreferences.getInstance();
  //   return prefs.getString('token');
  // }

  // Créer un nouveau véhicule
  // Future<void> createVehicle(Map<String, dynamic> vehicleData) async {
  //   try {
  //     // Récupérer le token
  //     final token = await getToken();

  //     // Préparer les en-têtes avec le token
  //     final headers = {
  //       "Content-Type": "application/json",
  //       if (token != null)
  //         "Authorization": "Bearer $token", // Ajouter le token si disponible
  //     };

  //     final response = await http.post(
  //       Uri.parse('$apiUrl/vehicules'), // Mettez à jour avec votre endpoint
  //       headers: headers,
  //       body: json.encode(vehicleData),
  //     );

  //     _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création du véhicule : $error');
  //   }
  // }
}
