import 'package:automoto/models/BrandVehicle/BrandVehicle.dart';

import '../models/brand.dart';
import '../api/api_brand.dart';

class BrandRepository {
  final ApiBrand apiBrand = ApiBrand();

  // Récupérer tous les Marques
  Future<List<Brand>> fetchBrands() async {
    List<dynamic> brandList = await apiBrand.fetchbrand();
    return brandList.map((item) => Brand.fromJson(item)).toList();
  }

  Future<List<Brand>> fetchbrandAll() async {
    List<dynamic> brandList = await apiBrand.fetchbrandAll();
    return brandList.map((item) => Brand.fromJson(item)).toList();
  }

  Future<List<BrandVehicle>> fetchAllBrandVehicle() async {
    List<dynamic> brandList = await apiBrand.fetchbrandAll();
    return brandList.map((item) => BrandVehicle.fromJson(item)).toList();
  }
}
