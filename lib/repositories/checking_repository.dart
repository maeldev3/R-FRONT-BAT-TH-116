import '../models/checking/checking.dart';
import '../api/api_checking.dart';
import 'dart:io';

class CheckingRepository {
  final ApiCheckings _apiChecking;

  // Constructeur avec injection de dépendance
  CheckingRepository(this._apiChecking);

  /// Crée un nouveau checking en utilisant l'API.
  Future<void> createChecking(Checking checking, List<File> images) async {
    try {
      // Convertir l'objet Checking en JSON et envoyer à l'API avec les images
      await _apiChecking.createCheckings(checking.toJson(), images);
    } catch (e) {
      // Gestion des erreurs lors de la création du checking
      throw Exception('Erreur lors de la création du checking : $e');
    }
  }

  Future<void> createCheckingRepository(checkings) async {
    try {
      print('information : $checkings');
      // Convertir l'objet Checking en JSON et envoyer à l'API avec les images
      await _apiChecking.createCheckingSansMedia(checkings);
    } catch (e) {
      // Gestion des erreurs lors de la création du checking
      throw Exception('Erreur lors de la création du checking : $e');
    }
  }

// Modification de la méthode pour accepter une liste de Checking
  // Future<void> createCheckingRepository(List<Checking> checkings) async {
  //   try {
  //     for (var checking in checkings) {
  //       print(
  //           'Information : ${checking.toJson()}'); // Affichez les informations de chaque checking
  //       // Convertir l'objet Checking en JSON et envoyer à l'API avec les images
  //       // await _apiChecking.createCheckingSansMedia(checking.toJson());
  //     }
  //   } catch (e) {
  //     // Gestion des erreurs lors de la création du checking
  //     throw Exception('Erreur lors de la création du checking : $e');
  //   }
  // }

  /// Récupère la liste des checkings depuis l'API.
  Future<List<Checking>> fetchCheckings() async {
    try {
      // Appeler l'API pour récupérer la liste des checkings
      List<dynamic> checkingList = await _apiChecking.fetchCheckings();
      // Convertir chaque élément en objet Checking
      return checkingList.map((item) => Checking.fromJson(item)).toList();
    } catch (e) {
      // Gestion des erreurs lors de la récupération des checkings
      throw Exception('Erreur lors de la récupération des checkings : $e');
    }
  }
}
