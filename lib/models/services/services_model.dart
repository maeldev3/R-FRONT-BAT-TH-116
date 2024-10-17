class Services {
  final String? id;
  final String? name;
  final String? tarif;

  Services({
    this.id,
    this.name,
    this.tarif,
  });
  factory Services.fromJson(Map<String, dynamic> json) {
    return Services(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
      tarif:
          json['tarif'] is String ? json['tarif'] : json['tarif']?.toString(),
    );
  }
}
