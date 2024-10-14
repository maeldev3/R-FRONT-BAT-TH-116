class Brand {
  final String? id;
  final String? name;
  final String? image;
  final String? url;

  Brand({
    this.id,
    this.name,
    this.image,
    this.url,
  });
  factory Brand.fromJson(Map<String, dynamic> json) {
    return Brand(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
      image:
          json['image'] is String ? json['image'] : json['image']?.toString(),
      url: json['url'] is String ? json['url'] : json['url']?.toString(),
    );
  }
}
