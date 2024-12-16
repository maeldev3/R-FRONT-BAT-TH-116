class Appointement {
  String? name;
  int? clientId;
  int? serviceId;
  int? motifId;
  int? garageId;
  DateTime? date;
  String? time;
  double? tarif;
  String? statut;
  String? description;

  Appointement({
    this.name,
    this.clientId,
    this.serviceId,
    this.motifId,
    this.garageId,
    this.date,
    this.time,
    this.tarif,
    this.statut,
    this.description,
  });

  // Convertir un objet JSON en instance de Booking
  factory Appointement.fromJson(Map<String, dynamic> json) {
    return Appointement(
      name: json['name'],
      clientId: json['client_id'],
      serviceId: json['service_id'],
      motifId: json['motif_id'],
      garageId: json['garage_id'],
      date: DateTime.parse(json['date']),
      time: json['heure'],
      tarif: double.tryParse(json['tarif'].toString()) ?? 0.0,
      statut: json['statut'],
      description: json['description'],
    );
  }

  // Convertir une instance de Booking en objet JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'client_id': clientId,
      'service_id': serviceId,
      'motif_id': motifId,
      'garage_id': garageId,
      'date': date?.toIso8601String(),
      'heure': time,
      'tarif': tarif,
      // 'statut': statut,
      'description': description,
    };
  }
}
