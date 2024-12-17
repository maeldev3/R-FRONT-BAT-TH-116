import 'annonce.dart'; // Importer la classe Annonce si elle est définie ailleurs

class AnnoncesResponse {
  final int count;
  final List<Annonce> annonces;

  AnnoncesResponse({
    required this.count,
    required this.annonces,
  });

  // Méthode pour créer un objet AnnoncesResponse à partir du JSON
  factory AnnoncesResponse.fromJson(Map<String, dynamic> json) {
    return AnnoncesResponse(
      count: json['count'],
      annonces: (json['annonces'] as List)
          .map((annonce) => Annonce.fromJson(annonce))
          .toList(),
    );
  }
}
