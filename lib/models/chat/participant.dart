import 'package:automoto/models/vehicle.dart';

class Participant {
  final int id;
  final int conversationId;
  final int vehiculeId;
  final Vehicule vehicule;

  Participant({
    required this.id,
    required this.conversationId,
    required this.vehiculeId,
    required this.vehicule,
  });

  factory Participant.fromJson(Map<String, dynamic> json) {
    return Participant(
      id: json['id'],
      conversationId: json['conversation_id'],
      vehiculeId: json['vehicule_id'],
      vehicule: Vehicule.fromJson(json['vehicule']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'conversation_id': conversationId,
      'vehicule_id': vehiculeId,
      'vehicule': vehicule.toJson(),
    };
  }
}
