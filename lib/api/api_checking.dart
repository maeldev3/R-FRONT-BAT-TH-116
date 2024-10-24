import 'dart:convert';
import 'package:http/http.dart' as http;
import '../../config.dart';
import '../services/auth_service.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';
import 'dart:io';
// import '../models/checking/checking.dart';

class ApiCheckings {
  final String apiUrl = AppConfig.baseUrl;
  final AuthService authService = AuthService();

  Future<void> createCheckingSansMedia(List<Map<String, dynamic>> data) async {
    try {
      print('Étape 1: Data reçue $data');

      // Créer une liste temporaire pour stocker les éléments à envoyer
      final List<Map<String, dynamic>> tmpData = [];

      for (var item in data) {
        print('Étape 2: Traitement de l\'item $item');

        // Créer un nouvel objet pour chaque item à envoyer
        Map<String, dynamic> newItem = {
          'color': item['color'],
          'category_id': item['category_id'],
          'observation': item['observation'],
          'inspection_id': item['inspection_id'],
          'file': [], // Initialiser une liste pour les fichiers
        };

        // Ajouter les fichiers à l'objet
        List<File> files = item['file'];
        for (var file in files) {
          // Vérifier que le fichier existe
          if (await file.exists()) {
            print('Étape 3: Le fichier ${file.path} existe');
            newItem['file'].add(file.path); // Ajouter le chemin du fichier
          } else {
            print('Étape 3: Le fichier ${file.path} n\'existe pas');
          }
        }

        tmpData.add(newItem); // Ajouter l'objet à la liste temporaire
        print('Étape 4: Item temporaire ajouté: $newItem');
      }

      // Créer une nouvelle requête multipart
      var request =
          http.MultipartRequest('POST', Uri.parse('$apiUrl/checking'));

      print('Étape 5: Requête Multipart créée');

      // Ajouter les données textuelles à la requête
      request.fields['data'] = json.encode(tmpData);
      print('Étape 6: Champs de la requête ajoutés avec les données $tmpData');

      // Ajouter les fichiers à la requête
      for (var item in tmpData) {
        for (var filePath in item['file']) {
          print('Étape 7: Ajout du fichier $filePath à la requête');
          // request.files
          //     .add(await http.MultipartFile.fromPath('file[]', filePath));
          request.files
              .add(await http.MultipartFile.fromPath('file[]', filePath));
        }
      }

      // Envoyer la requête
      print('Étape 8: Envoi de la requête');
      var response = await request.send();

      print('Étape 9: Réponse reçue');
      var jsonResponse = await http.Response.fromStream(response);
      _handleResponse(
          jsonResponse); // Appelez votre méthode de gestion de la réponse
    } catch (error) {
      print('Erreur: $error');
      throw Exception('Erreur lors de la création : $error');
    }
  }

  // Future<void> createCheckingSansMedia(data) async {
  //   try {
  //     print('data $data');
  //     final response = await http.post(
  //       Uri.parse('$apiUrl/checking'),
  //       headers: {'Content-Type': 'application/json'},
  //       body: json.encode(data),
  //     );

  //     _handleResponse(response);
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création : $error');
  //   }
  // }

  // Future<void> createCheckingSansMedia(List<Checking> checkings) async {
  //   try {
  //     // Créez une liste pour stocker les données à envoyer
  //     List<Map<String, dynamic>> dataToSend = [];

  //     for (var checking in checkings) {
  //       // Assurez-vous que checking n'est pas null
  //       if (checking != null) {
  //         dataToSend
  //             .add(checking.toJson()); // Ajoutez le JSON de chaque checking
  //       } else {
  //         print('Un des objets Checking est null');
  //       }
  //     }

  //     // Envoyer chaque objet sous forme de JSON
  //     for (var item in dataToSend) {
  //       final response = await http.post(
  //         Uri.parse('$apiUrl/checking'),
  //         headers: {'Content-Type': 'application/json'},
  //         body: json.encode(item),
  //       );

  //       _handleResponse(response);
  //     }
  //   } catch (error) {
  //     throw Exception('Erreur lors de la création : $error');
  //   }
  // }

  /// Créer un nouveau "Checking" avec les données et les fichiers associés.
  Future<void> createCheckings(
      Map<String, dynamic> checkingData, List<File> selectedFiles) async {
    try {
      var uri = Uri.parse('$apiUrl/checking');
      var request = http.MultipartRequest('POST', uri);

      // Ajout des champs de texte (données du Checking)
      checkingData.forEach((key, value) {
        request.fields[key] = value.toString();
      });

      // Ajout des fichiers (images et vidéos)
      for (var file in selectedFiles) {
        final mimeType =
            lookupMimeType(file.path) ?? 'application/octet-stream';
        final mimeParts = mimeType.split('/');

        request.files.add(
          await http.MultipartFile.fromPath(
            'file',
            file.path,
            contentType: MediaType(mimeParts[0], mimeParts[1]),
          ),
        );
      }

      // Envoi de la requête
      final response = await request.send();

      // Gestion de la réponse
      if (response.statusCode == 201) {
        final responseData = await http.Response.fromStream(response);
        print('Checking créé avec succès : ${responseData.body}');
      } else {
        final responseData = await http.Response.fromStream(response);
        throw Exception(
            'Erreur lors de la création des checkings : ${responseData.body}');
      }
    } catch (error) {
      throw Exception('Erreur lors de la création des checkings : $error');
    }
  }

  /// Méthode privée pour gérer la réponse de l'API
  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      return json.decode(response.body);
    } else {
      throw Exception(
          'Erreur API: ${response.statusCode}, Message: ${response.reasonPhrase}');
    }
  }

  /// Récupérer la liste des checkings
  Future<List<dynamic>> fetchCheckings() async {
    try {
      final response = await http.get(Uri.parse('$apiUrl/checking'));
      return _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la récupération des checkings : $error');
    }
  }

  /// Mettre à jour un checking
  Future<void> updateChecking(int id, Map<String, dynamic> checkingData) async {
    try {
      final response = await http.put(Uri.parse('$apiUrl/checking/$id'),
          headers: {"Content-Type": "application/json"},
          body: json.encode(checkingData));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la mise à jour du checking : $error');
    }
  }

  /// Supprimer un checking
  Future<void> deleteChecking(int id) async {
    try {
      final response = await http.delete(Uri.parse('$apiUrl/checking/$id'));
      _handleResponse(response);
    } catch (error) {
      throw Exception('Erreur lors de la suppression du checking : $error');
    }
  }
}
