class Equipement {
  final int? id; // Utilisé pour le champ `id` de la table
  final String? name; // Utilisé pour le champ `name` de la table
  final String? description; // Utilisé pour le champ `description` de la table

  Equipement({
    this.id,
    this.name,
    this.description,
  });

  // Méthode pour créer un objet Equipement à partir d'une Map (par exemple, d'une réponse d'API)
  factory Equipement.fromJson(Map<String, dynamic> json) {
    return Equipement(
      id: json['id'] as int?,
      name: json['name'] as String?,
      description: json['description'] as String?,
    );
  }

  // Méthode pour convertir un objet Equipement en Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
    };
  }
}
