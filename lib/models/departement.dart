class Departement {
  final String nom;
  final String code;
  final String codeRegion;

  Departement({
    required this.nom,
    required this.code,
    required this.codeRegion,
  });

  // Factory pour créer une instance de Departement à partir d'un Map (JSON)
  factory Departement.fromJson(Map<String, dynamic> json) {
    return Departement(
      nom: json['nom'] as String,
      code: json['code'] as String,
      codeRegion: json['codeRegion'] as String,
    );
  }

  // Méthode pour convertir une instance de Departement en Map (JSON)
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'code': code,
      'codeRegion': codeRegion,
    };
  }

  @override
  String toString() =>
      'Departement(nom: $nom, code: $code, codeRegion: $codeRegion)';
}
