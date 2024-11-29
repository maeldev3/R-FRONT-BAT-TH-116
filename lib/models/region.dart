import 'dart:convert';

class Region {
  final String? nom;
  final String? code;

  Region({required this.nom, required this.code});

  // Factory pour créer une instance de Region à partir d'un Map (JSON)
  factory Region.fromJson(Map<String, dynamic> json) {
    return Region(
      nom: json['nom'] as String?,
      code: json['code'] as String?,
    );
  }

  // Méthode pour convertir une instance de Region en Map (JSON)
  Map<String, dynamic> toJson() {
    return {
      'nom': nom,
      'code': code,
    };
  }

  String toCustomJson() {
    return '{"nom": "$nom", "code": "$code"}';
  }

  @override
  String toString() => "{'nom: '$nom', code: '$code'}";
}
