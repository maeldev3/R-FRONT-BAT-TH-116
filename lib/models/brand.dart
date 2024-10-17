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
        id: json['id'],
        name: json['name'],
        image: json['image'],
        url: json['url']);
  }
}
