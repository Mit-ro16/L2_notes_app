import 'package:assignment/presentation/features/login/bloc/login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,

          children: [
            SizedBox(height: 40),
            Center(child: Image.asset("assets/images/logo.png")),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Plant',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xffC4C4C4),
                    fontSize: 18,
                  ),
                ),
                Text(
                  'SHOP',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xff004643),
                    fontSize: 18,
                  ),
                ),
              ],
            ),

            SizedBox(height: 30),
            Text(
              "Sign in to your account",
              style: GoogleFonts.manrope(
                fontSize: 20,
                fontWeight: FontWeight.w600,
                color: Color.fromRGBO(0, 70, 67, 1),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Email Address",
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            TextField(
              controller: emailController,
              decoration: InputDecoration(
                labelText: "Enter your email address",
                labelStyle: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    "Password",
                    style: GoogleFonts.manrope(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            TextField(
              controller: passwordController,
              decoration: InputDecoration(
                labelText: "Enter your password",
                labelStyle: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
                border: OutlineInputBorder(),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(210, 16, 0, 0),
              child: Text(
                'Forgot password?',
                style: GoogleFonts.manrope(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color.fromRGBO(117, 117, 117, 1),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'I’ve read and agreed to User Agreement \nand Privacy Policy',

                      maxLines: 2,
                      style: GoogleFonts.manrope(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 50),
            SizedBox(
              height: 48,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  context.read<LoginBloc>().add(
                    SignInEvent(
                      email: emailController.text,
                      password: passwordController.text,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadiusGeometry.circular(100),
                  ),
                  backgroundColor: Color(0xff004643),
                ),
                child: Text(
                  "Sign in",
                  style: GoogleFonts.manrope(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            Center(
              child: Padding(
                padding: const EdgeInsets.only(top: 16),
                child: BlocConsumer<LoginBloc, LoginState>(
                  listener: (context, state) {
                    if (state is LoginErrorState) {
                      ScaffoldMessenger.of(
                        context,
                      ).showSnackBar(SnackBar(content: Text(state.error)));
                    } else if (state is LoginSuccessState) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Sign in Successful')),
                      );
                      Center(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 16),
                          child: BlocConsumer<LoginBloc, LoginState>(
                            listener: (context, state) {
                              if (state is LoginErrorState) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(state.error)),
                                );
                              } else if (state is LoginSuccessState) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Sign in Successful')),
                                );
                                context.go('/home');
                              }
                            },
                            builder: (context, state) {
                              if (state is LoginLoadingState) {
                                return CircularProgressIndicator();
                              } else if (state is LoginInitial) {
                                return Text(
                                  "other way to sign in",
                                  style: TextStyle(color: Color(0xff757575)),
                                );
                              }
                              return SizedBox();
                            },
                          ),
                        ),
                      );
                    }
                  },
                  builder: (context, state) {
                    if (state is LoginLoadingState) {
                      return Center(child: CircularProgressIndicator());
                    } else if (state is LoginInitial) {
                      return Text(
                        "other way to sign in",
                        style: TextStyle(color: Color(0xff757575)),
                      );
                    }
                    return SizedBox();
                  },
                ),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Don't have an account? "),
                TextButton(
                  onPressed: () {
                    context.push('/signup');
                  },
                  child: Text(
                    'Create Account',
                    style: TextStyle(color: Color(0xff004643)),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
