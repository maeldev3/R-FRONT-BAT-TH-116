// class Appointment {
//   int? id;
//   String? name;
//   int? client_id;
//   int? service_id;
//   int? motif_id;
//   int? garage_id;
//   String? date;
//   String? heure;
//   double? tarif;
//   String? statut;
//   String? description;

//   Appointment({
//     this.id,
//     this.name,
//     this.client_id,
//     this.service_id,
//     this.motif_id,
//     this.garage_id,
//     this.date,
//     this.heure,
//     this.tarif,
//     this.statut,
//     this.description,
//   });

//   // Convertir un objet JSON en instance de Booking
//   factory Appointment.fromJson(Map<String, dynamic> json) {
//     return Appointment(
//       id: json['id'],
//       name: json['name'],
//       client_id: json['client_id'],
//       service_id: json['service_id'],
//       motif_id: json['motif_id'],
//       garage_id: json['garage_id'],
//       date: json['date'],
//       heure: json['heure'],
//       tarif: double.tryParse(json['tarif'].toString()) ?? 0.0,
//       statut: json['statut'],
//       description: json['description'],
//     );
//   }

//   // Convertir une instance de Booking en objet JSON
//   Map<String, dynamic> toJson() {
//     return {
//       'name': name,
//       'client_id': client_id,
//       'service_id': service_id,
//       'motif_id': motif_id,
//       'garage_id': garage_id,
//       'date': date,
//       'heure': heure,
//       'tarif': tarif,
//       'statut': statut,
//       'description': description,
//     };
//   }

//   // Override de la méthode toString() pour afficher les informations de l'objet
//   @override
//   String toString() {
//     return 'Appointment(id: $id, name: $name, client_id: $client_id, service_id: $service_id, '
//         'motif_id: $motif_id, garage_id: $garage_id, date: $date, heure: $heure, '
//         'tarif: $tarif, statut: $statut, description: $description)';
//   }
// }

import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/motifs/motif_model.dart';
import 'package:automoto/models/services/services_model.dart';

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
  Client? client;
  Garage? garage;
  Motifs? motif;
  Services? service;

  Appointment(
      {this.id,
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
      this.client, // Initialisation du client
      this.garage,
      this.service,
      this.motif});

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
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      // garage: json['garage'] != null ? Garage.fromJson(json['garage']) : null,
      garage: json['garage'] != null ? Garage.fromJson(json['garage']) : null,
      motif: json['motif'] != null ? Motifs.fromJson(json['motif']) : null,
      service:
          json['service'] != null ? Services.fromJson(json['service']) : null,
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
      // 'statut': statut,
      'description': description,
    };
  }

  // Override de la méthode toString() pour afficher les informations de l'objet
  @override
  String toString() {
    return 'Appointment(id: $id, name: $name, client_id: $client_id, service_id: $service_id, '
        'motif_id: $motif_id, garage_id: $garage_id, date: $date, heure: $heure, '
        'tarif: $tarif, statut: $statut, description: $description), '
        'Garage: ${garage?.toString() ?? "No Garage"},'
        'Motif: ${motif?.toString() ?? "No motif"},'
        'service: ${service?.toString() ?? "No service"},'
        'Client: ${client?.toString() ?? "No Client"}';
  }
}
