import 'dart:convert';
import 'dart:io';
import 'package:automoto/models/typevehicule.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import '../../config.dart';
import '../auth_service.dart';

class VehiculeService {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  Future<List<TypeVehicule>> fetchAllTypesVehicles() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/typevehicules'));
      print('Response de fetchAllTypesVehicles: ${response.body}');

      if (response.statusCode == 200 || response.statusCode == 201) {
        List<dynamic> jsonResponse = json.decode(response.body);

        if (jsonResponse.isEmpty) {
          return []; // Retourner une liste vide si aucune donnée
        }

        return jsonResponse
            .map((typeVehicule) => TypeVehicule.fromJson(typeVehicule))
            .toList();
      } else {
        throw Exception("Failed to load type vehicles: ${response.statusCode}");
      }
    } catch (e) {
      throw Exception("Error fetching type vehicle: $e");
    }
  }
}
