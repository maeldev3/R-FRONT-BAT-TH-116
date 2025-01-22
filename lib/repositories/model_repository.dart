import '../models/model_marque.dart';
import '../api/api_model_marque.dart';

class ModelBrandRepository {
  final ApiModelMarque apiService = ApiModelMarque();

  Future<List<ModelBrand>> fetchModelbrand() async {
    List<dynamic> vehicleList = await apiService.fetchModelVehicule();
    return vehicleList.map((vehicle) => ModelBrand.fromJson(vehicle)).toList();
  }

  Future<List<ModelBrand>> fetchModelsByBrand(id) async {
    List<dynamic> brandList = await apiService.fetchModelsByBrand(id);
    return brandList.map((item) => ModelBrand.fromJson(item)).toList();
  }

  // Future<List<ModelBrand>> fetchModelsByBrandId(id) async {
  //   List<dynamic> modelList = await apiService.fetchAllModelsByBrandId(id);
  //   print("ETOOOOO::${modelList}");
  //   return modelList.map((item) => ModelBrand.fromJson(item)).toList();
  // }

  Future<List<ModelBrand>> fetchModelsByBrandId(List<int> ids) async {
    List<ModelBrand> allModels = [];

    for (int id in ids) {
      print("🔎 Fetch models for brand ID: $id");
      List<dynamic> modelList = await apiService.fetchAllModelsByBrandId(id);

      print(
          "📩 Réponse API pour $id : ${modelList}"); // Vérifie ce que ça renvoie

      allModels.addAll(modelList.map((item) => ModelBrand.fromJson(item)));
    }

    return allModels;
  }
}
