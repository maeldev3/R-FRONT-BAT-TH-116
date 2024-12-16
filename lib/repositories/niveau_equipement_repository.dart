import 'package:automoto/api/api_niveau_equipement.dart';
import 'package:automoto/models/niveauEquipement.dart';

class NiveauEquipementRepository {
  final ApiNiveauEquipement api = ApiNiveauEquipement();

  Future<List<NiveauEquipement>> fetchtypeNiveauxEquipement() async {
    List<dynamic> data = await api.fetchtypeNiveauxEquipement();
    return data.map((item) => NiveauEquipement.fromJson(item)).toList();
  }
}
