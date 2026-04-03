class User {
  final String id;
  final String phone;
  final String name;
  final String? avatar;
  final String? bio;

  User({
    required this.id,
    required this.phone,
    required this.name,
    this.avatar,
    this.bio,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      phone: json['phone'] as String,
      name: json['name'] as String,
      avatar: json['avatar'] as String?,
      bio: json['bio'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'phone': phone,
      'name': name,
      'avatar': avatar,
      'bio': bio,
    };
  }

  User copyWith({
    String? id,
    String? phone,
    String? name,
    String? avatar,
    String? bio,
  }) {
    return User(
      id: id ?? this.id,
      phone: phone ?? this.phone,
      name: name ?? this.name,
      avatar: avatar ?? this.avatar,
      bio: bio ?? this.bio,
    );
  }

  static User get mockUser => User(
    id: '1',
    phone: '13800138000',
    name: '咖啡猎人小陈',
    avatar: 'https://api.dicebear.com/7.x/avataaars/svg?seed=chen',
    bio: '专注手冲咖啡5年',
  );
}