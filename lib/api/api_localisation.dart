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

//https://api-adresse.data.gouv.fr/search/?q=B%C3%A9court&postcode=62240
  // Récupérer les détails d'une adresse avec un code postal

  // Future<List<Map<String, dynamic>>> fetchAddressDetails(
  //     String address, String postalCode) async {
  Future<List<dynamic>> fetchAddressDetails(
      String address, String postalCode) async {
    final url =
        'https://api-adresse.data.gouv.fr/search/?q=$address&postcode=$postalCode';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);

        // Accédez aux informations utiles
        final features = data['features'] as List;

        if (features.isNotEmpty) {
          List<Map<String, dynamic>> addressDetails = [];

          for (var feature in features) {
            final properties = feature['properties'];

            final label = properties['label']; // Adresse complète
            final city = properties['city']; // Ville
            final postcode = properties['postcode']; // Code postal
            final country = properties['country']; // Pays
            final type = properties['type']; // Type de la localisation
            final municipality = properties['municipality']; // Municipalité
            final context =
                properties['context']; // Contexte (région, département)
            final coordinates = feature['geometry']
                ['coordinates']; // Coordonnées (longitude, latitude)

            addressDetails.add({
              'label': label,
              'city': city,
              'postcode': postcode,
              'country': country,
              'type': type,
              'municipality': municipality,
              'context': context,
              'latitude': coordinates[1],
              'longitude': coordinates[0],
            });

            // Affichage des informations récupérées
            print('Adresse complète: $label');
            print('Ville: $city');
            print('Code postal: $postcode');
            print('Pays: $country');
            print('Type: $type');
            print('Municipalité: $municipality');
            print('Contexte: $context');
            print(
                'Coordonnées: Latitude - ${coordinates[1]}, Longitude - ${coordinates[0]}');
          }

          return addressDetails;
        } else {
          print('Aucune adresse trouvée');
          return [];
        }
      } else {
        print(
            'Erreur lors de la récupération des données: ${response.statusCode}');
        return [];
      }
    } catch (e) {
      print('Erreur: $e');
      return [];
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
