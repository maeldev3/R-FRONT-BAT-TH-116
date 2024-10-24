import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/category/category.dart';
import '../../config.dart';

class CategoryRepository {
  final String apiUrl;

  // Le constructeur initialise l'apiUrl
  CategoryRepository() : apiUrl = AppConfig.baseUrl;

  // Méthode pour récupérer les catégories
  Future<List<Category>> fetchCategories() async {
    try {
      // Effectuer la requête GET
      final response = await http.get(Uri.parse('$apiUrl/categories/children'));

      // Vérifier le code de statut de la réponse
      if (response.statusCode == 200) {
        // Décoder le corps de la réponse en JSON
        final List<dynamic> jsonData = json.decode(response.body);
        // Mapper les données JSON vers une liste de catégories
        return jsonData.map((json) => Category.fromJson(json)).toList();
      } else {
        throw Exception(
            'Erreur lors de la récupération des catégories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de connexion : $e');
    }
  }

  Future<List<Category>> fetchParentCategories() async {
    try {
      // Effectuer la requête GET
      final response = await http.get(Uri.parse('$apiUrl/categories/parent'));

      // Vérifier si le code de statut est 200 ou 201
      if (response.statusCode == 200 || response.statusCode == 201) {
        // Décoder le corps de la réponse en JSON
        final List<dynamic> jsonData = json.decode(response.body);
        // Mapper les données JSON vers une liste de catégories
        return jsonData.map((json) => Category.fromJson(json)).toList();
      } else {
        throw Exception(
            'Erreur lors de la récupération des catégories: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Erreur de connexion : $e');
    }
  }
}
