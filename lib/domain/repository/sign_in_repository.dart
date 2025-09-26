import 'package:firebase_auth/firebase_auth.dart';

abstract class SignInRepository {
  Future<User?> signIn(String email, String password);
}