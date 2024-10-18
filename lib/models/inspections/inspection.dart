class Inspections {
  int? id;
  int? garageId;
  int? clientId;
  String? type;
  String? rapport;
  double? prix;

  Inspections({
    this.id,
    this.garageId,
    this.clientId,
    this.type,
    this.rapport,
    this.prix,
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
    };
  }
}
