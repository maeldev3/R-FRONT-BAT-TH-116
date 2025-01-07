import 'package:automoto/api/api_mysearch.dart';
import 'package:automoto/models/annonce.dart';
import 'package:automoto/models/annonce_search_response.dart';

class MyserachRepository {
  final ApiMysearch api = ApiMysearch();

  Future<List<Annonce>> fetchMysearch() async {
    List<dynamic> data = await api.fetchRMySearch();
    return data.map((item) => Annonce.fromJson(item)).toList();
  }
  // final List<dynamic> data = await api.fetchMysearchAll();

  // return data.map((item) => Annonce.fromJson(item)).toList();
  Future<List<dynamic>> fetchMysearchAll() async {
    try {
      final List<dynamic> data = await api.fetchMysearchAll();
      return data;
    } catch (error) {
      throw Exception('Erreur lors de la récupération des annonces : $error');
    }
  }

  // Future<AnnonceSearchResponse> fetchMysearchAll() async {
  //   return await api.fetchMysearch(); // Passez les filtres à l'API
  // }
}
