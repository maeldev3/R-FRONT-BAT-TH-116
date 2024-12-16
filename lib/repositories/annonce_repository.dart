import 'package:automoto/config.dart';
import 'package:http/http.dart';
import 'package:http/http.dart';

import '../models/annonce.dart';
import '../api/api_annonce.dart';

class AnnonceRepository {
  final AnnonceApiService apiService;
  final String apiUrl = AppConfig.baseUrl;
  // Constructor with the 'apiService' parameter
  AnnonceRepository({required this.apiService});

  Future<List<Annonce>> getAllAnnonces() async {
    return await apiService.fetchAnnonces();
  }

  Future<List<Annonce>> filterAnnonce() async {
    return await apiService.fetchfilterAnnonces();
  }

  Future<Annonce> createAnnonce(Annonce annonce) async {
    return await apiService.createAnnonce(annonce);
  }
}
