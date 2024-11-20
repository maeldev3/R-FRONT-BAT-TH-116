import 'dart:convert';
import 'package:automoto/models/region.dart';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';

class ApiLocalisation {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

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

  Future<void> fetchRegionCodes() async {
    try {
      final response =
          await http.get(Uri.parse('https://geo.api.gouv.fr/regions'));

      if (response.statusCode == 200) {
        final List<dynamic> regions = json.decode(response.body);

        // Parcourir la liste des régions et afficher leur nom et code
        for (var region in regions) {
          final regionCode = region['code']; // Le code de la région
          final regionName = region['nom']; // Le nom de la région

          print('Région: $regionName, Code: $regionCode');
        }
      } else {
        print(
            'Erreur lors de la récupération des régions: ${response.statusCode}');
      }
    } catch (e) {
      print('Erreur: $e');
    }
  }

  // Récupérer les départements d'une région donnée
  Future<List<dynamic>> fetchDepartments(String regionCode) async {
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

  Future<List<String>> fetchDepartmentCodes(String regionCode) async {
    final response = await http.get(
        Uri.parse('https://geo.api.gouv.fr/regions/$regionCode/departements'));

    if (response.statusCode == 200) {
      // Parsez la réponse JSON pour extraire les départements
      final List<dynamic> departments = json.decode(response.body);

      // Retourner les codes des départements
      return departments
          .map((department) => department['code'].toString())
          .toList();
    } else {
      throw Exception('Échec de la récupération des départements');
    }
  }

  // Récupérer les communes d'un département
  Future<List<dynamic>> fetchCommunes(String departmentCode) async {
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

  // Récupérer les détails d'une adresse avec un code postal
  Future<void> fetchAddressDetails(String address, String postalCode) async {
    final url =
        'https://api-adresse.data.gouv.fr/search/?q=$address&postcode=$postalCode';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        // Accédez aux informations utiles
        final features = data['features'] as List;

        if (features.isNotEmpty) {
          final feature = features[0];
          final label = feature['properties']['label']; // Adresse complète
          final city = feature['properties']['city']; // Ville
          final postcode = feature['properties']['postcode']; // Code postal
          final country = feature['properties']['country']; // Pays

          // Affichez les informations récupérées
          print('Adresse complète: $label');
          print('Ville: $city');
          print('Code postal: $postcode');
          print('Pays: $country');
        } else {
          print('Aucune adresse trouvée');
        }
      } else {
        print(
            'Erreur lors de la récupération des données: ${response.statusCode}');
      }
    } catch (e) {
      print('Erreur: $e');
    }
  }

  // Fonction pour récupérer toutes les informations de localisation
  Future<void> fetchLocationData(String regionCode, String departmentCode,
      String address, String postalCode) async {
    try {
      // Récupérer les régions
      final regions = await fetchRegions();
      print('Régions: $regions');

      // Récupérer les départements pour une région donnée
      final departments = await fetchDepartments(regionCode);
      print('Départements dans la région $regionCode: $departments');

      // Récupérer les communes pour un département donné
      final communes = await fetchCommunes(departmentCode);
      print('Communes dans le département $departmentCode: $communes');

      // Récupérer les détails d'adresse
      await fetchAddressDetails(address, postalCode);
    } catch (e) {
      print('Erreur lors de la récupération des données de localisation: $e');
    }
  }
}
