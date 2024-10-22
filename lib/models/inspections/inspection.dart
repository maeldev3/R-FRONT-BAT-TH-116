class Inspections {
  int? id;
  int? garageId;
  int? clientId;
  String? type;
  String? rapport;
  double? prix;
  int? automotoId; // Nouveau champ
  String? automotoType; // Nouveau champ

  Inspections({
    this.id,
    this.garageId,
    this.clientId,
    this.type,
    this.rapport,
    this.prix,
    this.automotoId, // Initialiser dans le constructeur
    this.automotoType, // Initialiser dans le constructeur
  });

  // Conversion de JSON à l'objet Inspections
  factory Inspections.fromJson(Map<String, dynamic> json) {
    return Inspections(
      id: json['id'],
      garageId: json['garage_id'],
      clientId: json['client_id'],
      type: json['type'],
      rapport: json['rapport'],
      prix: json['prix']?.toDouble(),
      automotoId: json['automoto_id'], // Ajouter la conversion pour automotoId
      automotoType:
          json['automoto_type'], // Ajouter la conversion pour automotoType
    );
  }

  // Conversion de l'objet Inspections en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'garage_id': garageId,
      'client_id': clientId,
      'type': type,
      'rapport': rapport,
      'prix': prix,
      'automoto_id': automotoId, // Inclure automotoId
      'automoto_type': automotoType, // Inclure automotoType
    };
  }
}
