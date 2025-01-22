import 'package:flutter/material.dart';
import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';
import 'package:automoto/models/model_marque.dart';

class SelectedModelsProvider with ChangeNotifier {
  Map<int, List<ModelBrand>> _selectedModelsByBrand = {};

  Map<int, List<ModelBrand>> get selectedModelsByBrand =>
      _selectedModelsByBrand;

  void selectModels(int brandId, List<ModelBrand> models) {
    _selectedModelsByBrand[brandId] = models;
    notifyListeners();
  }

  void clearSelection() {
    _selectedModelsByBrand.clear();
    notifyListeners();
  }
}
