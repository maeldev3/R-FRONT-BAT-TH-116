class ParentCategory {
  final int id;
  final String name;

  ParentCategory({required this.id, required this.name});

  factory ParentCategory.fromJson(Map<String, dynamic> json) {
    return ParentCategory(
      id: json['id'],
      name: json['name'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id, // Inclure l'id dans la conversion
      'name': name,
    };
  }
}
