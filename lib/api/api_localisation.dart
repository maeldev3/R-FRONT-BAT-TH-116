import 'dart:convert';
import 'package:automoto/models/commune.dart';
import 'package:automoto/models/region.dart';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';

class ApiLocalisation {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

//https://geo.api.gouv.fr/regions
//https://geo.api.gouv.fr/regions/27/departements
//https://geo.api.gouv.fr/departements/21/communes
//https://api-adresse.data.gouv.fr/search/?q=B%C3%A9court&postcode=62240

  // Récupérer toutes les régions
  Future<List<dynamic>> fetchRegions() async {
    final response =
        await http.get(Uri.parse('https://geo.api.gouv.fr/regions'));

    if (response.statusCode == 200) {
      // final List<dynamic> regions = json.decode(response.body);
      // return regions.map((region) => region['nom'].toString()).toList();
      return json.decode(response.body);
    } else {
      throw Exception('Échec de la récupération des régions');
    }
  }

  // Récupérer les départements d'une région donnée
  Future<List<dynamic>> fetchDepartments(regionCode) async {
    final code = int.parse(regionCode);
    final response = await http.get(
        Uri.parse('https://geo.api.gouv.fr/regions/$regionCode/departements'));

    if (response.statusCode == 200) {
      // final List<dynamic> departments = json.decode(response.body);
      // return departments
      //     .map((department) => department['nom'].toString())
      //     .toList();
      return json.decode(response.body);
    } else {
      throw Exception('Échec de la récupération des départements');
    }
  }

  // Récupérer les communes d'un département
  Future<List<dynamic>> fetchCommunes(String departmentCode) async {
    print('departmentCode $departmentCode');
    final response = await http.get(Uri.parse(
        'https://geo.api.gouv.fr/departements/$departmentCode/communes'));

    if (response.statusCode == 200) {
      // final List<dynamic> communes = json.decode(response.body);
      // return communes.map((commune) => commune['nom'].toString()).toList();
      return json.decode(response.body);
    } else {
      throw Exception('Échec de la récupération des communes');
    }
  }

  Future<Map<String, dynamic>> fetchAddressDetails(
      String address, List<String> postalCodes) async {
    final url = Uri.https(
      'api-adresse.data.gouv.fr',
      '/search/',
      {
        'q': address,
        'postcode': postalCodes.join(','),
      },
    );
    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        final features = data['features'] as List?;

        if (features != null && features.isNotEmpty) {
          List<Map<String, dynamic>> addressDetails = [];

          for (var feature in features) {
            final properties = feature['properties'] ?? {};
            final geometry = feature['geometry'] ?? {};

            addressDetails.add({
              'label': properties['label'] ?? 'N/A',
              'city': properties['city'] ?? 'N/A',
              'postcode': properties['postcode'] ?? 'N/A',
              'country': properties['country'] ?? 'N/A',
              'type': properties['type'] ?? 'N/A',
              'municipality': properties['municipality'] ?? 'N/A',
              'context': properties['context'] ?? 'N/A',
              'latitude': geometry['coordinates']?[1] ?? 'N/A',
              'longitude': geometry['coordinates']?[0] ?? 'N/A',
            });
          }

          // Return both address details and original data
          return {'addressDetails': addressDetails, 'data': data};
        } else {
          print('Aucune adresse trouvée.');
          return {
            'addressDetails': [],
            'data': data
          }; // Return empty addressDetails if no features
        }
      } else {
        print('Erreur HTTP: ${response.statusCode}');
        return {
          'addressDetails': [],
          'data': {}
        }; // Return empty addressDetails on error
      }
    } catch (e) {
      print('Erreur: $e');
      return {
        'addressDetails': [],
        'data': {}
      }; // Return empty addressDetails on exception
    }
  }

  // Fonction pour récupérer toutes les informations de localisation
  Future<void> fetchLocationData(String regionCode, String departmentCode,
      String address, List<String> postalCode) async {
    try {
      // Récupérer les régions
      final regions = await fetchRegions();
      // print('Régions: $regions');

      // Récupérer les départements pour une région donnée
      // final departments = await fetchDepartments(regionCode);
      // print('Départements dans la région $regionCode: $departments');

      // Récupérer les communes pour un département donné
      final communes = await fetchCommunes(departmentCode);
      // print('Communes dans le département $departmentCode: $communes');

      // Récupérer les détails d'adresse
      await fetchAddressDetails(address, postalCode);
    } catch (e) {
      print('Erreur lors de la récupération des données de localisation: $e');
    }
  }
}
