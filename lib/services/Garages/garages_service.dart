// import 'dart:convert';
// import 'package:automoto/models/garage/garages_model.dart';
// import 'package:http/http.dart' as http;

// class GaragesService {
//   final String apiUrl = "http://localhost:8000/api/garages/all";

//   Future<List<Garage>> fetchAllGarages() async {
//     try {
//       final response = await http.get(Uri.parse(apiUrl));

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
// }

import 'dart:convert';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:http/http.dart' as http;

class GaragesService {
  final String apiUrl = "http://localhost:8000/api/garages/all";

  // Modifié pour inclure un paramètre de recherche
  Future<List<Garage>> fetchAllGarages([String? searchQuery]) async {
    try {
      // Si une requête de recherche est présente, l'ajouter en tant que paramètre à l'URL
      String url = apiUrl;
      if (searchQuery != null && searchQuery.isNotEmpty) {
        url = "$apiUrl?search=$searchQuery";
      }

      final response = await http.get(Uri.parse(url));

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
