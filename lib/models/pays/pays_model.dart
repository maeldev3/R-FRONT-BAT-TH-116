class Pays {
  final String? id;
  final String? name;
  final String? code;
  final String? flag;

  Pays({this.id, this.name, this.code, this.flag});
  factory Pays.fromJson(Map<String, dynamic> json) {
    return Pays(
      id: json['id'] is String ? json['id'] : json['id']?.toString(),
      name: json['name'] is String ? json['name'] : json['name']?.toString(),
      code: json['code'] is String ? json['code'] : json['code']?.toString(),
      flag: json['flag'] is String ? json['flag'] : json['flag']?.toString(),
    );
  }
  // JSON serialization
  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'flag': flag,
    };
  }
}
