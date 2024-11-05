import '../models/model_marque.dart';
import '../api/api_models.dart';
import '../models/Vehicle.dart';

class ModelsWithVehiculeRepository {
  final ApiModels apiModels = ApiModels();

  // Future<List<ModelBrand>> fetchModelswithVehicule(id) async {
  //   List<dynamic> brandList = await apiModels.fetchModelswithVehicule(id);
  //   return brandList.map((item) => ModelBrand.fromJson(item)).toList();
  // }

  // Future<List<ModelBrand>> fetchModelswithVehicule(id) async {
  //   Map<String, dynamic> responseJson =
  //       await apiModels.fetchModelswithVehicule(id);

  //   // Extracting the model list
  //   List<dynamic> brandList = responseJson['model'];

  //   // Map to ModelBrand objects
  //   return brandList.map((item) => ModelBrand.fromJson(item)).toList();
  // }

  // Future<Map<String, dynamic>> fetchModelswithVehicule(int id) async {
  //   try {
  //     // Fetch data from the API
  //     Map<String, dynamic> responseJson =
  //         await apiModels.fetchModelswithVehicule(id);

  //     // Extracting the model list
  //     List<dynamic> brandList = responseJson['model'];

  //     // Extracting the vehicle data
  //     Map<String, dynamic> vehicleData = responseJson['vehicule'];

  //     // Map to ModelBrand objects
  //     List<ModelBrand> models =
  //         brandList.map((item) => ModelBrand.fromJson(item)).toList();

  //     // Prepare a map to hold model and vehicle data
  //     return {
  //       'models': models,
  //       'vehicles': vehicleData,
  //     };
  //   } catch (error) {
  //     throw Exception('Error fetching models and vehicles: $error');
  //   }
  // }

  Future<Map<String, dynamic>> fetchModelswithVehicule(int id) async {
    try {
      // Fetch data from the API
      Map<String, dynamic> responseJson =
          await apiModels.fetchModelswithVehicule(id);

      // Extracting the model list
      List<dynamic> brandList = responseJson['model'];

      // Extracting the vehicle data
      List<dynamic> vehicleList = responseJson['modelwithVehicule'];

      // Map to ModelBrand objects
      List<ModelBrand> models =
          brandList.map((item) => ModelBrand.fromJson(item)).toList();

      // Prepare a map to hold model and vehicle data
      Map<String, List<Vehicle>> vehiclesMap = {};

      print('vehicleList $vehicleList');

      return {'models': models, 'vehiculewithmodel': vehicleList};
    } catch (error) {
      throw Exception('Error fetching models and vehicles: $error');
    }
  }

  // Future<Map<String, dynamic>> fetchModelswithVehicule(int id) async {
  //   try {
  //     // Fetch data from the API
  //     Map<String, dynamic> responseJson =
  //         await apiModels.fetchModelswithVehicule(id);

  //     // Extracting the model list
  //     List<dynamic> brandList = responseJson['model'];

  //     // Extracting the vehicle data, which is a list of maps
  //     List<dynamic> vehicleList = responseJson['vehicule'];

  //     // Map to ModelBrand objects
  //     List<ModelBrand> models =
  //         brandList.map((item) => ModelBrand.fromJson(item)).toList();

  //     // Prepare a list to hold vehicle data
  //     List<Vehicle> vehicles = [];

  //     // Iterate through each vehicle in the vehicle list
  //     for (var vehicleEntry in vehicleList) {
  //       vehicleEntry.forEach((modelName, vehiclesArray) {
  //         for (var vehicleData in vehiclesArray) {
  //           vehicles.add(Vehicle.fromJson(vehicleData));
  //         }
  //       });
  //     }

  //     // Prepare a map to hold model and vehicle data
  //     return {
  //       'models': models,
  //       'vehicles': vehicles,
  //     };
  //   } catch (error) {
  //     throw Exception('Error fetching models and vehicles: $error');
  //   }
  // }
}
