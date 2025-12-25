import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flash_chat3/Screens/LoginScreen/LoginScreen.dart';

class SplashScreen extends StatelessWidget {
  static const String routeName = "splash";

  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacementNamed(context, LoginScreen.routeName);
    });

    return Scaffold(
      body: Center(
        child: Image.asset('assets/logo.png'), // Replace with your logo
      ),
    );
  }
}
