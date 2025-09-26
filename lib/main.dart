import 'package:assignment/core/di/di.dart';
import 'package:assignment/core/routes/app_router.dart';
import 'package:assignment/domain/usecases/sign_in_usecase.dart';
import 'package:assignment/domain/usecases/sign_up_usecase.dart' show SignUpUsecase;
import 'package:assignment/firebase_options.dart';
import 'package:assignment/presentation/features/login/bloc/login_bloc.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';



final AppRouter appRouter = AppRouter();
final Di diObj = Di();
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await diObj.init();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBloc(di<SignInUsecase>(), di<SignUpUsecase>()),
      child: MaterialApp.router(
        routerConfig: appRouter.goRouter,
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(textTheme: GoogleFonts.manropeTextTheme()),
      ),
    );
  }
}
