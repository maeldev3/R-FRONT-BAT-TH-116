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
}
