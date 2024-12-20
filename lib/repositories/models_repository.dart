import 'package:automoto/models/vehicle.dart';

import '../models/model_marque.dart';
import '../api/api_models.dart';

class ModelsWithVehiculeRepository {
  final ApiModels apiModels = ApiModels();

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
      Map<String, List<Vehicule>> vehiclesMap = {};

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
