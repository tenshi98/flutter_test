// AUTH – Model (Data layer)
// Parses the dummyjson login response

import '../../domain/entities/auth_entity.dart';

class AuthModel extends AuthEntity {
  const AuthModel({
    required super.token,
    super.id,
    required super.email,
  });

  factory AuthModel.fromJson(Map<String, dynamic> json, String email) {
    return AuthModel(
      token: json['accessToken'] as String,
      id: json['id'] as int?,
      email: email,
    );
  }

  Map<String, dynamic> toJson() => {
    'token': token,
    'id': id,
    'email': email,
  };
}
