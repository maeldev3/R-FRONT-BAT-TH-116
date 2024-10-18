class Images {
  final String url;

  Images({required this.url});

  factory Images.fromJson(Map<String, dynamic> json) {
    return Images(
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
