import 'package:assignment/presentation/features/home/screen/home_screen.dart';
import 'package:assignment/presentation/features/login/screen/login_screen.dart';
import 'package:assignment/presentation/features/login/screen/signup_screen.dart';
import 'package:go_router/go_router.dart';

class AppRouter {
  final GoRouter goRouter = GoRouter(
    initialLocation: '/signin',
    routes: [
      GoRoute(path: '/signin', builder: (context, builder) => LoginScreen()),
      GoRoute(path: '/signup', builder: (context, builder) => SignUpScreen()),
      GoRoute(path: '/home', builder: (context, builder) => HomeScreen()),
    ],
  );
}
