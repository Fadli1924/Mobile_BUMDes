class UserModel {
  final int id;
  final String name;
  final String email;
  final String phone;
  final String? photoUrl;
  final String address;
  final DateTime createdAt;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    this.photoUrl,
    required this.address,
    required this.createdAt,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as int,
      name: json['name'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      photoUrl: json['photoUrl'] as String?,
      address: json['address'] as String,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }
}
