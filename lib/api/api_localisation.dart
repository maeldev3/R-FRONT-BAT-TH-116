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

//https://nominatim.openstreetmap.org/search?q=Antananarivo%2C%20Madagascar&format=json&addressdetails=1
//https://nominatim.openstreetmap.org/search?q=Ambato%2C%20Ambohidratrimo%2C%20ANALAMANGA%2C%20Madagascar&format=json&addressdetails=1
//https://nominatim.openstreetmap.org/search?q=Ambato%2C%20Ambohidratrimo%2C%20ANALAMANGA%2C%20Madagascar&format=json&addressdetails=1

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

  // Future<List<dynamic>> fetchComuneQuartier(String qrt, String commune) async {
  //   // Correctement formater l'URL avec les paramètres correctement encodés
  //   final url = Uri.parse(
  //       'https://nominatim.openstreetmap.org/search?format=json&addressdetails=1&q=${Uri.encodeComponent(qrt)},${Uri.encodeComponent(commune)},Madagascar&limit=1');

  //   // Faire la requête HTTP
  //   final response = await http.get(url);

  //   // Afficher des informations utiles sur la réponse
  //   print('Status code: ${response.statusCode}');
  //   print('Response body: ${response.body}');

  //   // Vérifier si la requête a réussi
  //   if (response.statusCode == 200) {
  //     // Retourner la réponse décodée au format JSON
  //     return json.decode(response.body);
  //   } else {
  //     // Si la requête échoue, lancer une exception
  //     throw Exception('Échec de la récupération des départements');
  //   }
  // }

  Future<http.Response> fetchComuneQuartier(String qrt, String commune) async {
    // Correctement formater l'URL avec les paramètres correctement encodés
    final url = Uri.parse(
        'https://nominatim.openstreetmap.org/search?format=json&addressdetails=1&q=${Uri.encodeComponent(qrt)},${Uri.encodeComponent(commune)},Madagascar&limit=1');

    // Faire la requête HTTP
    // final response = await http.get(url);
    return await http.get(url);
    // // Afficher des informations utiles sur la réponse
    // print('Status code: ${response.statusCode}');
    // print('Response body: ${response.body}');

    // // Vérifier si la requête a réussi
    // if (response.statusCode == 200) {
    //   // Retourner la réponse décodée au format JSON
    //   return json.decode(response.body);
    // } else {
    //   // Si la requête échoue, lancer une exception
    //   throw Exception('Échec de la récupération des départements');
  }
}
