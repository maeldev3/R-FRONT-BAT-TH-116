class Call {
  final int? id;
  final int? initiatorId;
  final int? receiverId;
  final int? groupId;
  final String? type; // 'audio' ou 'video'
  final String? vehicleRegistration;
  final String? status; // 'ongoing', 'missed', 'completed'
  final DateTime? startedAt;
  final DateTime? endedAt;
  final String? receiverVehicleRegistration;

  Call(
      {this.id,
      this.initiatorId,
      this.receiverId,
      this.groupId,
      this.type,
      this.vehicleRegistration,
      this.status,
      this.startedAt,
      this.endedAt,
      this.receiverVehicleRegistration});

  /// Convertit un JSON en objet `Call`
  factory Call.fromJson(Map<String, dynamic> json) {
    return Call(
      id: json['id'],
      initiatorId: json['initiator_id'],
      receiverId: json['receiver_id'],
      groupId: json['group_id'],
      type: json['type'],
      vehicleRegistration: json['vehicle_registration'],
      receiverVehicleRegistration: json['receiver_vehicle_registration'],
      status: json['status'],
      startedAt: json['started_at'] != null
          ? DateTime.parse(json['started_at'])
          : null,
      endedAt:
          json['ended_at'] != null ? DateTime.parse(json['ended_at']) : null,
    );
  }

  /// Convertit un objet `Call` en JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'initiator_id': initiatorId,
      'receiver_id': receiverId,
      'group_id': groupId,
      'type': type,
      'vehicle_registration': vehicleRegistration,
      'receiver_vehicle_registration': receiverVehicleRegistration,
      'status': status,
      'started_at': startedAt?.toIso8601String(),
      'ended_at': endedAt?.toIso8601String(),
    };
  }
}
