
class Neighborhood {
  final String id;
  final String name;
  final String wilaya;
  final String municipality;
  final int membersCount;
  final bool isActive;

  const Neighborhood({
    required this.id,
    required this.name,
    required this.wilaya,
    required this.municipality,
    this.membersCount = 0,
    this.isActive = true,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'wilaya': wilaya,
      'municipality': municipality,
      'membersCount': membersCount,
      'isActive': isActive,
    };
  }

  factory Neighborhood.fromJson(Map<String, dynamic> json) {
    return Neighborhood(
      id: json['id'],
      name: json['name'],
      wilaya: json['wilaya'],
      municipality: json['municipality'],
      membersCount: json['membersCount'] ?? 0,
      isActive: json['isActive'] ?? true,
    );
  }
}
