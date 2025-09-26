import 'package:firebase_auth/firebase_auth.dart';

abstract class SignUpRepository {
  Future<User?> signUp(String email, String password);
}
