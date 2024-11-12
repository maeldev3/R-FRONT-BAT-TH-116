import 'package:automoto/models/motifs/motif_model.dart';

class Services {
  final String? id;
  final String? name;
  final String? tarif;
  Motifs? motif;

  Services({this.id, this.name, this.tarif, this.motif});
  factory Services.fromJson(Map<String, dynamic> json) {
    return Services(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
      tarif:
          json['tarif'] is String ? json['tarif'] : json['tarif']?.toString(),
      motif: json['motif'] != null ? Motifs.fromJson(json['motif']) : null,
    );
  }
  // Override de la méthode toString()
  @override
  String toString() {
    return 'Services(id: $id, name: $name, tarif: $tarif)';
  }
}
