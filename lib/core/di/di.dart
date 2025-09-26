import 'package:assignment/core/utils/firebase_utils.dart';
import 'package:assignment/data/datasourse/remote_datasource.dart';
import 'package:assignment/data/repository_impl/login_repository_impl.dart';
import 'package:assignment/data/repository_impl/sign_up_repository_impl.dart';
import 'package:assignment/domain/repository/sign_in_repository.dart';
import 'package:assignment/domain/repository/sign_up_repository.dart';
import 'package:assignment/domain/usecases/sign_in_usecase.dart';
import 'package:assignment/domain/usecases/sign_up_usecase.dart';
import 'package:get_it/get_it.dart';

final di = GetIt.instance;
class Di {
  Future<void> init() async {
    di.registerLazySingleton<FirebaseUtils>(() => FirebaseUtils());
    di.registerLazySingleton(() => RemoteDataSources(firebaseUtils: di()));
    di.registerLazySingleton<SignInRepository>(
      () => SignInRepoImpl(remoteDataSources: di()),
    );
    di.registerLazySingleton<SignUpRepository>(
      () => SignUpRepoImpl(remoteDataSources: di()),
    );
    di.registerLazySingleton(() => SignInUsecase(signInRepository: di()));
    di.registerLazySingleton(() => SignUpUsecase(signUpRepository: di()));
  }
}
