import 'package:automoto/api/api_equipement.dart';
import 'package:automoto/models/Equipement.dart';

class EquipementReporitory {
  final ApiEquipement api = ApiEquipement();

  Future<List<Equipement>> fetchEquipement() async {
    List<dynamic> data = await api.fetchEquipement();
    return data.map((item) => Equipement.fromJson(item)).toList();
  }
}
