import 'package:assignment/data/datasourse/remote_datasource.dart';
import 'package:assignment/domain/repository/sign_up_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';

class SignUpRepoImpl extends SignUpRepository {
  final RemoteDataSources remoteDataSources;

  SignUpRepoImpl({required this.remoteDataSources});
  @override
  Future<User?> signUp(String email, String password) {
    return remoteDataSources.signUp(email, password);
  }
}
