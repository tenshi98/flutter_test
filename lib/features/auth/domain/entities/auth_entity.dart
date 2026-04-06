// AUTH – Entity (Domain layer)

class AuthEntity {
  final String token;
  final int? id;
  final String email;

  const AuthEntity({
    required this.token,
    this.id,
    required this.email,
  });
}
