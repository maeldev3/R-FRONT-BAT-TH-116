class Client {
  int? id;
  final String? name;
  final String? firstName;
  final String? address;
  final String? ville;
  final String? phone;

  Client({
    this.id,
    this.name,
    this.firstName,
    this.address,
    this.ville,
    this.phone,
  });

  factory Client.fromJson(Map<String, dynamic> json) {
    return Client(
      id: json['id'],
      name: json['name'],
      firstName: json['first_name'],
      address: json['address'],
      ville: json['ville'],
      phone: json['phone'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': address,
      'firstName': firstName,
      'ville': ville,
      'phone': phone,
    };
  }
}
