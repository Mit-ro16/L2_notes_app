import 'dart:async';

import 'package:assignment/domain/usecases/sign_in_usecase.dart';
import 'package:assignment/domain/usecases/sign_up_usecase.dart';
import 'package:bloc/bloc.dart';

import 'package:meta/meta.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final SignInUsecase signInUsecase;
  final SignUpUsecase signUpUsecase;
  LoginBloc(this.signInUsecase, this.signUpUsecase) : super(LoginInitial()) {
    on<InitialLoginEvent>(initialLoginEvent);
    on<SignInEvent>(signInEvent);
    on<SignUpEvent>(signUpEvent);
  }

  FutureOr<void> signInEvent(
    SignInEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoadingState());
    final user = await signInUsecase.signIn(event.email, event.password);
    if (user != null) {
      emit(LoginSuccessState());
    } else {
      emit(LoginErrorState(error: 'Error while Logging'));
    }
  }

  FutureOr<void> signUpEvent(
    SignUpEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoginLoadingState());
    await signUpUsecase.signUp(event.email, event.password);
    emit(SignUpSuccessState());
  }

  FutureOr<void> initialLoginEvent(
    InitialLoginEvent event,
    Emitter<LoginState> emit,
  ) {
    emit(LoginInitial());
  }
}
