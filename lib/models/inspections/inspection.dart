import 'package:automoto/models/garage/garages_model.dart';
import 'package:automoto/models/client/client_model.dart';
import 'package:automoto/models/vehicle.dart'; // Import client

class Inspections {
  int? id;
  int? garageId;
  int? clientId;
  String? type;
  String? rapport;
  double? prix;
  int? automotoId;
  String? automotoType;
  int? vehicleId;

  Client? client; // Nouveau champ pour le client
  Garage? garage;
  Vehicule? automoto; // Nouveau champ pour le Vehicule
  String? status;
  Inspections(
      {this.id,
      this.garageId,
      this.clientId,
      this.type,
      this.rapport,
      this.prix,
      this.automotoId,
      this.automotoType,
      this.client, // Initialiser dans le constructeur
      this.garage, // Initialiser dans le constructeur
      this.automoto,
      this.status,
      this.vehicleId});

  factory Inspections.fromJson(Map<String, dynamic> json) {
    return Inspections(
      id: json['id'],
      garageId: json['garage_id'],
      clientId: json['client_id'],
      status: json['status'],
      // type: json['type'],
      // rapport: json['rapport'],
      // prix: (json['prix'] != null)
      //     ? double.tryParse(json['prix'].toString())
      //     : 0.0,
      automotoId: json['automoto_id'],
      automotoType: json['automoto_type'],
      // vehicleId: json['vehicule_id'],
      client: json['client'] != null ? Client.fromJson(json['client']) : null,
      garage: json['garage'] != null && json['garage']['images'] != null
          ? Garage.fromJson(json['garage'])
          : null,
      automoto:
          json['automoto'] != null ? Vehicule.fromJson(json['automoto']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      // 'id': id,
      'garage_id': 2,
      'client_id': clientId,
      'type': 'type',
      'rapport': 'rapport',
      'prix': 203,
      'automoto_id': automotoId,
      'automoto_type': 'App\Models\Vehicule',
      // 'client': client?.toJson(),
      // 'garage': garage?.toJson(),
    };
  }

  @override
  String toString() {
    return 'Inspections { '
        'garageId: $garageId, '
        'clientId: $clientId, '
        // 'vehicleId: $vehicleId, '
        // 'type: $type, '
        // 'rapport: $rapport, '
        // 'prix: $prix, '
        'automotoType: $automotoType, '
        'automotoId: $automotoId'
        'status:$status'
        '}';
  }
}
