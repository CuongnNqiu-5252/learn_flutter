import 'package:flutter_application_1/domain/entities/user.dart';

abstract class AuthRepository {
  Future<User> signIn(String email, String password);
  // Future<String> signUp(String email, String password);
  // Future<void> signOut();
}