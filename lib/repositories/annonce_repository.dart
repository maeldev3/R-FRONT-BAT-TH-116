import '../models/annonce.dart';
import '../api/api_annonce.dart';

// class AnnonceRepository {
//   // final AnnonceApiService apiService;
//   final AnnonceApiService apiService = AnnonceApiService();

//   // AnnonceRepository({required this.apiService});

//   Future<List<Annonce>> getAllAnnonces() async {
//     return await apiService.fetchAnnonces();
//   }

//   Future<Annonce> createAnnonce(Annonce annonce) async {
//     return await apiService.createAnnonce(annonce);
//   }
// }

class AnnonceRepository {
  final AnnonceApiService apiService;

  // Constructor with the 'apiService' parameter
  AnnonceRepository({required this.apiService});

  Future<List<Annonce>> getAllAnnonces() async {
    return await apiService.fetchAnnonces();
  }

  Future<Annonce> createAnnonce(Annonce annonce) async {
    return await apiService.createAnnonce(annonce);
  }
}
