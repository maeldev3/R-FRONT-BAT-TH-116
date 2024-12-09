import 'package:automoto/api/api_critairs.dart';
import 'package:automoto/models/critair.dart';

class CritairRepository {
  final ApiCritairs api = ApiCritairs();

  Future<List<CritAir>> fetchCritaires() async {
    List<dynamic> data = await api.fetchCritaires();
    return data.map((item) => CritAir.fromJson(item)).toList();
  }
}
