class Appointment {
  int? id;
  String? name;
  int? client_id;
  int? service_id;
  int? motif_id;
  int? garage_id;
  String? date;
  String? heure;
  double? tarif;
  String? statut;
  String? description;

  Appointment({
    this.id,
    this.name,
    this.client_id,
    this.service_id,
    this.motif_id,
    this.garage_id,
    this.date,
    this.heure,
    this.tarif,
    this.statut,
    this.description,
  });

  // Convertir un objet JSON en instance de Booking
  factory Appointment.fromJson(Map<String, dynamic> json) {
    return Appointment(
      id: json['id'],
      name: json['name'],
      client_id: json['client_id'],
      service_id: json['service_id'],
      motif_id: json['motif_id'],
      garage_id: json['garage_id'],
      date: json['date'],
      heure: json['heure'],
      tarif: double.tryParse(json['tarif'].toString()) ?? 0.0,
      statut: json['statut'],
      description: json['description'],
    );
  }

  // Convertir une instance de Booking en objet JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'client_id': client_id,
      'service_id': service_id,
      'motif_id': motif_id,
      'garage_id': garage_id,
      'date': date,
      'heure': heure,
      'tarif': tarif,
      'statut': statut,
      'description': description,
    };
  }
}
