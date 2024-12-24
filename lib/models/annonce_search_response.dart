import 'package:automoto/models/search.dart';

import 'annonce.dart'; // Importer la classe Annonce si elle est définie ailleurs

class AnnonceSearchResponse {
  final List<Search> search;
  final List<Annonce> annonce;

  AnnonceSearchResponse({
    required this.search,
    required this.annonce,
  });

  // Méthode pour créer un objet AnnoncesResponse à partir du JSON
  factory AnnonceSearchResponse.fromJson(Map<String, dynamic> json) {
    return AnnonceSearchResponse(
      search: (json['search'] as List)
          .map((annonce) => Search.fromJson(annonce))
          .toList(),
      annonce: (json['annonce'] as List)
          .map((annonce) => Annonce.fromJson(annonce))
          .toList(),
    );
  }
}
