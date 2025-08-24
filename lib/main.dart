import 'package:flutter/material.dart';
import 'package:mobile_flutter/screens/home_screen.dart';
import 'package:mobile_flutter/screens/login_screen.dart';
import 'package:mobile_flutter/screens/signup_screen.dart';
import 'package:mobile_flutter/screens/splash_screen.dart';
import 'package:mobile_flutter/models/auth_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Auth App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/signup': (context) => const SignupScreen(),
        '/home': (context) {
          final authService = AuthService();
          if (authService.isLoggedIn) {
            return HomeScreen(user: authService.currentUser!);
          } else {
            return const LoginScreen();
          }
        },
      },
      home: const SplashScreen(),
    );
  }
}
