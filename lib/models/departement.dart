class Departement {
  final String nom;
  final String code;
  final String codeRegion;

  Departement({
    required this.nom,
    required this.code,
    required this.codeRegion,
  });

  factory Departement.fromJson(Map<String, dynamic> json) {
    return Departement(
      nom: json['nom'] as String,
      code: json['code'] as String,
      codeRegion: json['codeRegion'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'code': code,
      'codeRegion': codeRegion,
    };
  }

  String toCustomJson() {
    return '{"nom": "$nom", "code": "$code", "codeRegion": "$codeRegion"}';
  }

  @override
  String toString() {
    return "{'nom': '$nom', 'code': '$code', 'codeRegion': '$codeRegion'}";
  }
}
