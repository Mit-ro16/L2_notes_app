import 'package:assignment/domain/repository/sign_in_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignInUsecase {
  final SignInRepository signInRepository;

  SignInUsecase({required this.signInRepository});
  Future<User?> signIn(String email, String password) async {
    return signInRepository.signIn(email, password);
  }
}
