import '../repositories/auth_repository.dart';

class LoginUseCase {
  final AuthRepository repo;

  LoginUseCase(this.repo);

  Future login(String email, String password) {
    return repo.signIn(email, password);
  }
}