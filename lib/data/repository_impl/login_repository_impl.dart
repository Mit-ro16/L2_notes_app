import 'package:assignment/data/datasourse/remote_datasource.dart';
import 'package:assignment/domain/repository/sign_in_repository.dart';
import 'package:firebase_auth/firebase_auth.dart';


class SignInRepoImpl extends SignInRepository {
  final RemoteDataSources remoteDataSources;

  SignInRepoImpl({required this.remoteDataSources});
  @override
  Future<User?> signIn(String email, String password) async {
    return await remoteDataSources.signIn(email, password);
  }
}
