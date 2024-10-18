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
}
