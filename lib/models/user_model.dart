class User {
  final String id;
  final String username; // Nouveau champ
  final String email;
  final bool isActive; // Nouveau champ
  final bool isSuperAdmin; // Nouveau champ
  final DateTime? emailVerifiedAt; // Nouveau champ
  final String password; // Nouveau champ
  final String token;
  final String profileImage;

  User({
    required this.id,
    required this.username, // Nouveau champ
    required this.email,
    required this.isActive, // Nouveau champ
    required this.isSuperAdmin, // Nouveau champ
    this.emailVerifiedAt, // Nouveau champ
    required this.password, // Nouveau champ
    required this.token, // Nouveau champ
    required this.profileImage,
  });
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] != null
          ? json['id'].toString()
          : '', // Assurez-vous que 'id' n'est pas null
      username: json['username'] ?? '', // Valeur par défaut si null
      email: json['email'] ?? '', // Assurez-vous que 'email' n'est pas null
      isActive: json['is_active'] is bool
          ? json['is_active']
          : true, // Valeur par défaut si null ou non booléen
      isSuperAdmin: json['is_super_admin'] is bool
          ? json['is_super_admin']
          : false, // Valeur par défaut si null ou non booléen
      emailVerifiedAt: json['email_verified_at'] != null
          ? DateTime.tryParse(json[
              'email_verified_at']) // Utiliser tryParse pour éviter les erreurs
          : null, // Gestion de la date
      password:
          json['password'] ?? '', // Assurez-vous que 'password' n'est pas null
      token: json['tokent'] ?? '',
      profileImage: json['tokent'] ?? '',
    );
  }
}
