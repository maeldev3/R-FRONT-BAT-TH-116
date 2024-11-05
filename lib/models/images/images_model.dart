// Garage Image
class GarageImage {
  final String url;

  GarageImage({required this.url});

  factory GarageImage.fromJson(Map<String, dynamic> json) {
    return GarageImage(
      url: json['url'],
    );
  }

  // Méthode toJson pour convertir l'image en JSON
  Map<String, dynamic> toJson() {
    return {
      'url': url,
    };
  }
}

// Customer Image
class CustomerImage {
  final String url;

  CustomerImage({required this.url});

  factory CustomerImage.fromJson(Map<String, dynamic> json) {
    return CustomerImage(
      url: json['url'],
    );
  }

  // Méthode toJson pour convertir l'image en JSON
  Map<String, dynamic> toJson() {
    return {
      'url': url,
    };
  }
}
