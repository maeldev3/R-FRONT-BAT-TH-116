import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../config.dart';
import 'package:mime/mime.dart';
import '../../config.dart';

class GaragesService {
  final String apiUrl = AppConfig.baseUrl;

  // Service pour lister les garages
  Future<List<Garage>> fetchAllGarages() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/garages/all'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse.map((garage) => Garage.fromJson(garage)).toList();
      } else {
        throw Exception("Failed to load garages: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching garages: $e");
    }
  }

  // Ajouter un nouveau garage avec images
  // Future<void> createNewGarage(
  //     Map<String, dynamic> garageData, List<File> selectedImages) async {
  //   try {
  //     final uri = Uri.parse('$apiUrl/garages');
  //     var request = http.MultipartRequest('POST', uri);

  //     // Ajout des champs de garage
  //     garageData.forEach((key, value) {
  //       request.fields[key] = value.toString();
  //     });

  //     // Ajout des images
  //     for (var file in selectedImages) {
  //       // Détermination du type MIME
  //       final mimeType = lookupMimeType(file.path) ?? 'image/jpeg';
  //       final mimeParts = mimeType.split('/');

  //       request.files.add(
  //         await http.MultipartFile.fromPath(
  //           'images',
  //           file.path,
  //           contentType: MediaType(
  //               mimeParts[0], mimeParts[1]), // Séparation du type MIME
  //         ),
  //       );
  //     }

  //     // Envoi de la requête
  //     final response = await request.send();

  //     // Gérer la réponse
  //     if (response.statusCode == 201) {
  //       final responseData = await http.Response.fromStream(response);
  //       print('Garage créé avec succès : ${responseData.body}');
  //     } else {
  //       final responseData = await http.Response.fromStream(response);
  //       throw Exception(
  //           'Erreur lors de la création du garage : ${responseData.body}');
  //     }
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création du garage : $error');
  //   }
  // }

  Future<void> createNewGarage(
      Map<String, dynamic> data, List<File> _selectedImages) async {
    try {
      // var uri = Uri.parse('$apiUrl/garages');
      var uri = Uri.parse('http://192.168.88.23:8000/api/garages');
      var request = http.MultipartRequest('POST', uri);

      // print('Sending request to $uri');

      // print('Images to upload: ${_selectedImages.map((e) => e.path)}');

      // Ajout des champs de texte
      data.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // Ajout des images avec le bon type de contenu
      for (var file in _selectedImages) {
        final mimeType = lookupMimeType(file.path) ?? 'image/jpeg';

        // final mimeParts = mimeType.split('/');

        request.files.add(
          await http.MultipartFile.fromPath(
            'images',
            file.path,
            contentType: MediaType.parse(mimeType), // Utiliser la méthode parse
          ),
        );
      }
      // print('Request fields: ${request.fields}');
      // Envoi de la requête
      final response = await request.send();

      // Gérer la réponse
      if (response.statusCode == 201) {
        final responseData = await http.Response.fromStream(response);
        // print('garages créé avec succès : ${responseData.body}');
      } else {
        final responseData = await http.Response.fromStream(response);
        print('body erreur $responseData.body');
        throw Exception(
            'Erreur lors de la création du garages 1 : ${responseData.body}');
      }
    } catch (error) {
      // Renvoie l'erreur pour un traitement ultérieur
      print('Erreur $error');
      throw Exception('Erreur lors de la création du garages : $error');
    }
  }

  // Future<void> createNewGarage(Map<String, dynamic> vehicleData) async {
  //   try {
  //     // final headers = await authService.getHeaders(); // Appel à AuthService
  //     final response = await http.post(
  //       Uri.parse('$apiUrl/garages'),
  //       headers: {'Content-Type': 'application/json'},
  //       body: json.encode(vehicleData),
  //     );

  //     _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création du véhicule : $error');
  //   }
  // }

  // // Méthode pour gérer la réponse et les erreurs
  // dynamic _handleResponse(http.Response response) {
  //   if (response.statusCode >= 200 && response.statusCode < 300) {
  //     return json.decode(response.body);
  //   } else {
  //     throw Exception(
  //         'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
  //   }
  // }
}
