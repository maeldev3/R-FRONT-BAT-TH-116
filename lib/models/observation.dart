class Observation {
  final int id;
  final String description;
  final int categoryId;

  Observation({
    required this.id,
    required this.description,
    required this.categoryId,
  });

  factory Observation.fromJson(Map<String, dynamic> json) {
    return Observation(
      id: json['id'],
      description: json['description'],
      categoryId: json['category_id'],
    );
  }
}
