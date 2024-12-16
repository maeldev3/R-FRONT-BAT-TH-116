import '../models/inspections/inspection.dart';
import '../api/api_inspections.dart';

class InspectionRepository {
  final ApiInspections _apiInspections;

  // Constructeur avec injection de dépendance
  InspectionRepository(this._apiInspections);

  /// Crée une nouvelle inspection en utilisant l'API.
  Future<void> createInspection(Inspections inspection) async {
    try {
      // Convertir l'objet Inspection en JSON et l'envoyer à l'API
      await _apiInspections.createInspections(inspection.toJson());
    } catch (e) {
      // Gestion des erreurs lors de la création de l'inspection
      throw Exception('Erreur lors de la création de l\'inspection : $e');
    }
  }

  /// Récupère la liste des inspections depuis l'API.
  // Future<List<Inspections>> fetchInspections() async {
  //   try {
  //     // Appeler l'API pour récupérer la liste des inspections
  //     List<dynamic> inspectionList = await _apiInspections.fetchInspection();
  //     // Convertir chaque élément en objet Inspection
  //     return inspectionList.map((item) => Inspections.fromJson(item)).toList();
  //   } catch (e) {
  //     // Gestion des erreurs lors de la récupération des inspections
  //     throw Exception('Erreur lors de la récupération des inspections : $e');
  //   }
  // }

  Future<List<Inspections>> fetchInspections() async {
    List<dynamic> items = await _apiInspections.fetchInspection();
    return items.map((item) => Inspections.fromJson(item)).toList();
  }
}
