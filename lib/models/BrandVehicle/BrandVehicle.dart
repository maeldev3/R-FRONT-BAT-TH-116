class BrandVehicle {
  final int? id;
  final String? name;
  final String? image;
  final String? url;
  final String? views_count;

  BrandVehicle({
    this.id,
    this.name,
    this.image,
    this.url,
    this.views_count,
  });

  factory BrandVehicle.fromJson(Map<String, dynamic> json) {
    return BrandVehicle(
      id: json['id'] is int
          ? json['id']
          : int.tryParse(json['id'].toString()), // Convertir en int
      views_count: json['views_count']?.toString(),
      name: json['name']?.toString(),
      image: json['image']?.toString(),
      url: json['url']?.toString(),
    );
  }
}
