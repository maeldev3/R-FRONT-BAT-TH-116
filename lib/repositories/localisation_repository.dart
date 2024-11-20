import 'package:automoto/api/api_localisation.dart';
import 'package:automoto/api/commune.dart';
import 'package:automoto/models/departement.dart';
import 'package:automoto/models/region.dart';

class LocalisationRepository {
  final ApiLocalisation api = ApiLocalisation();

  Future<List<Region>> fetchRegions() async {
    List<dynamic> data = await api.fetchRegions();
    return data.map((item) => Region.fromJson(item)).toList();
  }

  Future<List<Departement>> fetchDepartments(String item) async {
    List<dynamic> data = await api.fetchDepartments(item);
    return data.map((item) => Departement.fromJson(item)).toList();
  }

  Future<List<Commune>> fetchCommunes(String item) async {
    List<dynamic> data = await api.fetchCommunes(item);
    return data.map((item) => Commune.fromJson(item)).toList();
  }

  Future<List<Commune>> fetchAddressDetails(
      String address, String codepostal) async {
    List<dynamic> data = await api.fetchAddressDetails(address, codepostal);
    return data.map((item) => Commune.fromJson(item)).toList();
  }
}
