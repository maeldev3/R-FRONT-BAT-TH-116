class Motifs {
  final int? id; // Utiliser un int ici
  final String? name;

  Motifs({
    this.id,
    this.name,
  });

  factory Motifs.fromJson(Map<String, dynamic> json) {
    return Motifs(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      name: json['name'],
    );
  }
  // Override de la méthode toString()
  @override
  String toString() {
    return 'Motifs(id: $id, name: $name)';
  }
}
