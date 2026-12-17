
enum AdType {
  sale,
  purchase,
  exchange,
}

class Ad {
  final String id;
  final String title;
  final String description;
  final String category;
  final String location;
  final double price;
  final AdType type;
  final bool isVerified;
  final DateTime createdAt;

  const Ad({
    required this.id,
    required this.title,
    required this.description,
    required this.category,
    required this.location,
    required this.price,
    required this.type,
    this.isVerified = false,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'category': category,
      'location': location,
      'price': price,
      'type': type.name,
      'isVerified': isVerified,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  factory Ad.fromJson(Map<String, dynamic> json) {
    return Ad(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      category: json['category'],
      location: json['location'],
      price: (json['price'] as num).toDouble(),
      type: AdType.values.firstWhere(
        (value) => value.name == json['type'],
      ),
      isVerified: json['isVerified'] ?? false,
      createdAt: DateTime.parse(json['createdAt']),
    );
  }
}
