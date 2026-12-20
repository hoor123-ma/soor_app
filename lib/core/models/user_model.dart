class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String phone;
  final String? image;

  const UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      fullName: json['fullName'] as String,
      email: json['email'] as String,
      phone: json['phone'] as String,
      image: json['image'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'image': image,
    };
  }

  UserModel copyWith({
    String? id,
    String? name,
    String? fullName,
    String? email,
    String? phone,
    String? image,
  }) {
    return UserModel(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      image: image ?? this.image,
    );
  }
}
