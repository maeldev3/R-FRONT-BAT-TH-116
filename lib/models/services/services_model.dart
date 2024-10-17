class Services {
  final String? id;
  final String? name;

  Services({
    this.id,
    this.name,
  });
  factory Services.fromJson(Map<String, dynamic> json) {
    return Services(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
    );
  }
}
