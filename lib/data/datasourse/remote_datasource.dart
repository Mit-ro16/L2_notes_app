import 'package:assignment/core/utils/firebase_utils.dart';
import 'package:firebase_auth/firebase_auth.dart';


class RemoteDataSources {
  final FirebaseUtils firebaseUtils;

  RemoteDataSources({required this.firebaseUtils});
  Future<User?> signIn(String email, String password) async {
    final result = await firebaseUtils.signInWithEmail(email, password);
    return result.user;
  }

  Future<User?> signUp(String email, String password) async {
    final result = await firebaseUtils.signUpWithEmail(email, password);
    return result.user;
  }
}
