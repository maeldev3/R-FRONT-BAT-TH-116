import '../models/brand.dart';
import '../api/api_brand.dart';

class BrandRespository {
  final ApiBrand apiBrand = ApiBrand();

  // Récupérer tous les Marques
  Future<List<Brand>> fetchBrands() async {
    List<dynamic> brandList = await apiBrand.fetchbrand();
    return brandList.map((item) => Brand.fromJson(item)).toList();
  }
}
