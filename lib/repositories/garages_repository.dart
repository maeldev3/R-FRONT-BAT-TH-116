import 'dart:io';

import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/services/Garages/garages_service.dart';

class GaragesRepository {
  final GaragesService garageService = GaragesService();

  // Future<void> createGarage(Garage garage, List<File> images) async {
  //   await garageService.createNewGarage(garage.toJson(), images);
  // }
  Future<void> createGarage(Garage garage, List<File> images) async {
    await garageService.createNewGarage(garage.toJson(), images);
  }

  // Future<List<Vehicle>> myGarages() async {
  //   await garageService.myGarages();
  // }

  Future<List<Garage>> myGarages() async {
    List<dynamic> vehicleList = await garageService.myGarages();
    return vehicleList.map((item) => Garage.fromJson(item)).toList();
  }

  Future<List<Garage>> fetchAllGarages() async {
    List<dynamic> garageList = await garageService.fetchAllGarages();
    return garageList.map((vehicle) => Garage.fromJson(vehicle)).toList();
  }
}
