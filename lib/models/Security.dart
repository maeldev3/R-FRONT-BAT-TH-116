class Securite {
  final int? id;
  final String? nom;
  final String? description;

  Securite({
    this.id,
    this.nom,
    this.description,
  });

  // Factory constructor pour créer un Securite à partir d'un Map (par exemple, lors de la récupération de données d'une API)
  factory Securite.fromJson(Map<String, dynamic> json) {
    return Securite(
      id: json['id'],
      nom: json['nom'],
      description: json['description'],
    );
  }

  // Méthode pour convertir un Securite en Map (par exemple, lors de l'envoi de données à une API)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nom': nom,
      'description': description,
    };
  }
}
