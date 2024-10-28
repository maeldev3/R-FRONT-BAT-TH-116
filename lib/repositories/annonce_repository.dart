import '../models/annonce.dart';
import '../api/api_annonce.dart';

class AnnonceRepository {
  final AnnonceApiService apiService;

  AnnonceRepository({required this.apiService});

  Future<List<Annonce>> getAllAnnonces() async {
    return await apiService.fetchAnnonces();
  }

  Future<Annonce> createAnnonce(Annonce annonce) async {
    return await apiService.createAnnonce(annonce);
  }
}
