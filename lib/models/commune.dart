class Commune {
  final String? nom;
  final String? code;
  final String? codeDepartement;
  final String? siren;
  final String? codeEpci;
  final String? codeRegion;
  final List<String> codesPostaux;
  final int? population;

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

  factory Commune.fromJson(Map<String, dynamic> json) {
    return Commune(
      nom: json['nom'] as String?,
      code: json['code'] as String?,
      codeDepartement: json['codeDepartement'] as String?, // Nullable
      siren: json['siren'] as String?, // Nullable
      codeEpci: json['codeEpci'] as String?, // Nullable
      codeRegion: json['codeRegion'] as String?, // Nullable
      codesPostaux: List<String>.from(
          json['codesPostaux'] ?? []), // Default to empty list
      population: json['population'] as int?, // Nullable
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

  String toCustomJson() {
    return '{"nom": "$nom", "code": "$code","codeDepartement":"$codeDepartement","siren":"$siren","codeEpci":"$codeEpci","codeRegion":"$codeRegion","codesPostaux":"$codesPostaux","population":"$population"}';
  }

  // Surcharge de la méthode toString pour afficher toutes les informations
  @override
  String toString() {
    return '''
Commune:
  Nom: $nom
  Code: $code
  Code Département: $codeDepartement
  SIREN: $siren
  Code EPCI: $codeEpci
  Code Région: $codeRegion
  Codes Postaux: ${codesPostaux.join(", ")}
  Population: $population
''';
  }
}
