import 'package:automoto/api/api_localisation.dart';

import '../models/user_model.dart';

class LocalisationRepository {
  final ApiLocalisation api = ApiLocalisation();

  Future<List<dynamic>> fetchRegions() async {
    List<dynamic> data = await api.fetchRegions();
    return data.map((item) => User.fromJson(item)).toList();
  }
}
