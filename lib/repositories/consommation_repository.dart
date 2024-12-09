import 'package:automoto/api/api_consommation.dart';
import 'package:automoto/models/consommation.dart';

class ConsommationRepository {
  final ApiConsommation api = ApiConsommation();

  Future<List<Consommation>> fetchtypeConsommations() async {
    List<dynamic> data = await api.fetchtypeConsommations();
    return data.map((item) => Consommation.fromJson(item)).toList();
  }
}
