class Motifs {
  final String? id;
  final String? name;

  Motifs({
    this.id,
    this.name,
  });
  factory Motifs.fromJson(Map<String, dynamic> json) {
    return Motifs(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
    );
  }
}
