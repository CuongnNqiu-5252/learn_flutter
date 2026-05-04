class User {
  final String token;
  final String email;
  final String username;
  final String refreshToken;

  User({
    required this.token,
    required this.email,
    required this.username,
    required this.refreshToken,
  });
}