import '../models/model_marque.dart';
import '../api/api_models.dart';

class ModelsWithVehiculeRepository {
  final ApiModels apiModels = ApiModels();

  Future<List<ModelBrand>> fetchModelswithVehicule(id) async {
    List<dynamic> brandList = await apiModels.fetchModelswithVehicule(id);
    return brandList.map((item) => ModelBrand.fromJson(item)).toList();
  }
}
