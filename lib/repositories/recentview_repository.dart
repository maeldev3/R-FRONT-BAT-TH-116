import 'package:automoto/api/api_recentview.dart';
import 'package:automoto/models/annonce.dart';

class RecentviewRepository {
  final ApiRecentview api = ApiRecentview();

  Future<List<Annonce>> fetchRecentView() async {
    List<dynamic> data = await api.fetchRecentView();
    return data.map((item) => Annonce.fromJson(item)).toList();
  }
}
