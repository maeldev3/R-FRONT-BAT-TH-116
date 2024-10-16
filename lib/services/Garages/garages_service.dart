import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import '../../config.dart';
import 'package:mime/mime.dart';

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
      Map<String, dynamic> vehicleData, List<File> _selectedImages) async {
    try {
      var uri = Uri.parse('$apiUrl/garages');
      var request = http.MultipartRequest('POST', uri);

      // Ajout des champs de texte
      vehicleData.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // Ajout des images avec le bon type de contenu
      for (var file in _selectedImages) {
        final mimeType = lookupMimeType(file.path) ?? 'image/jpeg';
        final mimeParts = mimeType.split('/');

        request.files.add(
          await http.MultipartFile.fromPath(
            'images',
            file.path,
            contentType: MediaType.parse(mimeType), // Utiliser la méthode parse
          ),
        );
      }

      // Envoi de la requête
      final response = await request.send();

      // Gérer la réponse
      if (response.statusCode == 201) {
        final responseData = await http.Response.fromStream(response);
        print('garages créé avec succès : ${responseData.body}');
      } else {
        final responseData = await http.Response.fromStream(response);
        throw Exception(
            'Erreur lors de la création du garages 1 : ${responseData.body}');
      }
    } catch (error) {
      // Renvoie l'erreur pour un traitement ultérieur
      throw Exception('Erreur lors de la création du garages : $error');
    }
  }
}
