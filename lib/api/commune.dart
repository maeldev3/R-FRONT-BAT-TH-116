class Commune {
  final String nom;
  final String code;
  final String codeDepartement;
  final String siren;
  final String codeEpci;
  final String codeRegion;
  final List<String> codesPostaux;
  final int population;

  Commune({
    required this.nom,
    required this.code,
    required this.codeDepartement,
    required this.siren,
    required this.codeEpci,
    required this.codeRegion,
    required this.codesPostaux,
    required this.population,
  });

  // Méthode pour convertir un JSON en objet Commune
  factory Commune.fromJson(Map<String, dynamic> json) {
    return Commune(
      nom: json['nom'] as String,
      code: json['code'] as String,
      codeDepartement: json['codeDepartement'] as String,
      siren: json['siren'] as String,
      codeEpci: json['codeEpci'] as String,
      codeRegion: json['codeRegion'] as String,
      codesPostaux: List<String>.from(json['codesPostaux'] ?? []),
      population: json['population'] as int,
    );
  }

  // Méthode pour convertir un objet Commune en JSON
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'code': code,
      'codeDepartement': codeDepartement,
      'siren': siren,
      'codeEpci': codeEpci,
      'codeRegion': codeRegion,
      'codesPostaux': codesPostaux,
      'population': population,
    };
  }
}
