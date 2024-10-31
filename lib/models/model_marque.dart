// class ModelBrand {
//   final String? id;
//   final String? name;

//   ModelBrand({
//     this.id,
//     this.name,
//   });
//   factory ModelBrand.fromJson(Map<String, dynamic> json) {
//     return ModelBrand(
//       id: json['id'] is String ? json['id'] : json['id']?.toString(),
//       name: json['name'] is String ? json['name'] : json['name']?.toString(),
//     );
//   }
//   @override
//   String toString() {
//     return 'ModelBrand{id: $id, name: $name}';
//   }
// }

class ModelBrand {
  final String? id;
  final String? name;
  final String? image;
  final String? url;
  final int? parentId;
  final int? brandId;

  ModelBrand({
    this.id,
    this.name,
    this.image,
    this.url,
    this.parentId,
    this.brandId,
  });

  factory ModelBrand.fromJson(Map<String, dynamic> json) {
    return ModelBrand(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
      image: json['image'],
      url: json['url'],
      parentId: json['parent_id'],
      brandId: json['brand_id'],
    );
  }
}
