class ModelBrand {
  final String? id;
  final String? name;

  ModelBrand({
    this.id,
    this.name,
  });
  factory ModelBrand.fromJson(Map<String, dynamic> json) {
    return ModelBrand(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
    );
  }
  @override
  String toString() {
    return 'ModelBrand{id: $id, name: $name}';
  }
}
