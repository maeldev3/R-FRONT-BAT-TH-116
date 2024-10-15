import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../../config.dart';

// import 'dart:convert';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:http/http.dart' as http;

class GaragesService {
  final String apiUrl = AppConfig.baseUrl;

  Future<List<Garage>> fetchAllGarages() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/garages/all'));

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);
        return jsonResponse.map((garage) => Garage.fromJson(garage)).toList();
      } else {
        throw Exception("Failed to load garages: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching garages: $e");
    }
  }
}

// import 'dart:convert';
// import 'dart:io';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:http/http.dart' as http;
// import 'package:http_parser/http_parser.dart';
// import 'package:mime/mime.dart';

// class GaragesService {
//   final String apiUrl = "http://localhost:8000/api/garages/all";

//   // Service pour lister les garages
//   Future<List<Garage>> fetchAllGarages([String? searchQuery]) async {
//     try {
//       // Si une requête de recherche est présente, l'ajouter en tant que paramètre à l'URL
//       String url = apiUrl;
//       if (searchQuery != null && searchQuery.isNotEmpty) {
//         url = "$apiUrl?search=$searchQuery";
//       }

//       final response = await http.get(Uri.parse(url));

//       if (response.statusCode == 200 || response.statusCode == 201) {
//         List<dynamic> jsonResponse = json.decode(response.body);
//         return jsonResponse.map((garage) => Garage.fromJson(garage)).toList();
//       } else {
//         throw Exception("Failed to load garages: ${response.statusCode}");
//       }
//     } catch (e) {
//       throw Exception("Error fetching garages: $e");
//     }
//   }

//   // Add new Garage
//   Future<void> createNewGarage(
//       Map<String, dynamic> garageData, List<File> _selectedImages) async {
//     try {
//       final uri = Uri.parse('http://localhost:8000/api/garages');
//       var request = http.MultipartRequest('POST', uri);

//       garageData.forEach((key, value) {
//         request.fields[key] = value.toString();
//       });
//       // Ajout des images avec le bon type de contenu
//       for (var file in _selectedImages) {
//         final mimeType = lookupMimeType(file.path) ?? 'image/jpeg';
//         final mimeParts = mimeType.split('/');

//         request.files.add(
//           await http.MultipartFile.fromPath(
//             'images',
//             file.path,
//             contentType: MediaType.parse(mimeType), // Utiliser la méthode parse
//           ),
//         );
//       }
//       // Envoi de la requête
//       final response = await request.send();

//       // Gérer la réponse
//       if (response.statusCode == 201) {
//         final responseData = await http.Response.fromStream(response);
//         print('Véhicule créé avec succès : ${responseData.body}');
//       } else {
//         final responseData = await http.Response.fromStream(response);
//         throw Exception(
//             'Erreur lors de la création du véhicule 1 : ${responseData.body}'); // Utilisez le corps de la réponse pour plus d'informations
//       }
//     } catch (error) {
//       throw Exception('Erreur lors de la création du véhicule : $error');
//     }
//   }
// }
