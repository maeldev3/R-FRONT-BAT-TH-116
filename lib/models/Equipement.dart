class Equipement {
  final int? id; // Utilisé pour le champ `id` de la table
  final String? nom; // Utilisé pour le champ `nom` de la table
  final String? description; // Utilisé pour le champ `description` de la table
  final DateTime createdAt; // Champ pour les timestamps
  final DateTime updatedAt; // Champ pour les timestamps

  Equipement({
    this.id,
    this.nom,
    this.description,
    required this.createdAt,
    required this.updatedAt,
  });

  // Méthode pour créer un objet Equipement à partir d'une Map (par exemple, d'une réponse d'API)
  factory Equipement.fromJson(Map<String, dynamic> json) {
    return Equipement(
      id: json['id'] as int?,
      nom: json['nom'] as String?,
      description: json['description'] as String?,
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  // Méthode pour convertir un objet Equipement en Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }
}
