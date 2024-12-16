import 'package:automoto/api/api_typevehicule.dart';
import 'package:automoto/models/typevehicule.dart';

class TypevehiculeRepository {
  final ApiTypevehicule api = ApiTypevehicule();

  Future<List<TypeVehicule>> fetchTypeVehicule() async {
    List<dynamic> data = await api.fetchtypeVehicules();
    return data.map((item) => TypeVehicule.fromJson(item)).toList();
  }
}
