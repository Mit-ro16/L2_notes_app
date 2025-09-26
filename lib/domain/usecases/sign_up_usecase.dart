import 'package:assignment/domain/repository/sign_up_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpUsecase {
  final SignUpRepository signUpRepository;

  SignUpUsecase({required this.signUpRepository});
  Future<User?> signUp(String email, String password) async {
    return signUpRepository.signUp(email, password);
  }
}
