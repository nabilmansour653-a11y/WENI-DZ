
class WeniUser {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String wilaya;
  final String municipality;
  final String preferredLanguage;
  final bool isVerified;
  final DateTime createdAt;

  const WeniUser({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.wilaya,
    required this.municipality,
    this.preferredLanguage = 'ar',
    this.isVerified = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'wilaya': wilaya,
      'municipality': municipality,
      'preferredLanguage': preferredLanguage,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory WeniUser.fromJson(Map<String, dynamic> json) {
    return WeniUser(
      id: json['id'],
      fullName: json['fullName'],
      email: json['email'],
      phone: json['phone'],
      wilaya: json['wilaya'],
      municipality: json['municipality'],
      preferredLanguage: json['preferredLanguage'] ?? 'ar',
      isVerified: json['isVerified'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
