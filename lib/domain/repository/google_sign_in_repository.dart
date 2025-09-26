import 'package:firebase_auth/firebase_auth.dart';

abstract class GoogleSignInRepository {
  Future<User?> googleSignIn(String email, String password);
}