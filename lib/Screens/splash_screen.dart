import 'package:flutter/material.dart';
import 'package:taskyy/Screens/Login_screen.dart';
import 'package:taskyy/Screens/home_screen.dart';
import 'package:taskyy/Screens/onboarding_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routename = "splash";

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigatorfun();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF5F33E1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [Image.asset("assets/images/splash-logo.png")],
        ),
      ),
    );
  }

  void _navigatorfun() {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => OnboardingScreen()),
      );
    });
  }
}
