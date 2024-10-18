class Category {
  final String? name;
  final String? description;
  final int? parentId;
  final String? position;

  Category({
    this.name,
    this.description,
    this.parentId,
    this.position,
  });

  // Méthode pour créer une instance de Category à partir d'une map JSON
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      name: json['name'] as String?,
      description: json['description'] as String?,
      parentId: json['parent_id'] as int?,
      position: json['position'] as String?,
    );
  }

  // Méthode pour convertir une instance de Category en map JSON
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'description': description,
      'parent_id': parentId,
      'position': position,
    };
  }
}
