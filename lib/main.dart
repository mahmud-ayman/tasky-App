import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:taskyy/Screens/Login_screen.dart';
import 'package:taskyy/Screens/home_screen.dart';
import 'package:taskyy/Screens/onboarding_screen.dart';
import 'package:taskyy/Screens/splash_screen.dart';
import 'package:taskyy/Screens/task_details_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp();
  runApp(Taskyy());
}

//new
class Taskyy extends StatelessWidget {
  const Taskyy({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        HomeScreen.routename: (context) => HomeScreen(),
        OnboardingScreen.routename: (context) => OnboardingScreen(),
        LoginScreen.routename: (context) => LoginScreen(),
        TaskDetails.routename: (context) => TaskDetails(),
        SplashScreen.routename: (context) => SplashScreen(),
      },
      debugShowCheckedModeBanner: false,
      initialRoute: SplashScreen.routename,
    );
  }
}
