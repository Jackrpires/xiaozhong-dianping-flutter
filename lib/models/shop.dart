class Curator {
  final String name;
  final String avatar;
  final String bio;

  Curator({
    required this.name,
    required this.avatar,
    required this.bio,
  });

  factory Curator.fromJson(Map<String, dynamic> json) {
    return Curator(
      name: json['name'] as String,
      avatar: json['avatar'] as String,
      bio: json['bio'] as String,
    );
  }
}

class Shop {
  final String name;
  final String category;
  final String address;
  final String description;
  final List<String> tags;

  Shop({
    required this.name,
    required this.category,
    required this.address,
    required this.description,
    required this.tags,
  });

  factory Shop.fromJson(Map<String, dynamic> json) {
    return Shop(
      name: json['name'] as String,
      category: json['category'] as String,
      address: json['address'] as String,
      description: json['description'] as String,
      tags: List<String>.from(json['tags'] as List),
    );
  }
}

class Coordinates {
  final double lat;
  final double lng;

  Coordinates({
    required this.lat,
    required this.lng,
  });

  factory Coordinates.fromJson(Map<String, dynamic> json) {
    return Coordinates(
      lat: json['lat'] as double,
      lng: json['lng'] as double,
    );
  }
}