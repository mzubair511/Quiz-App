import 'dart:async';
import 'package:flutter/material.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();


    Timer(const Duration(seconds: 5), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const Home()), // Navigate to Home screen
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blueAccent,  // Splash Screen background color
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
           Text(textAlign: TextAlign.center,
               ' CS Quiz Challenge Computer science questions and boost your brainpower!',
             style: TextStyle(fontSize:  24, color: Colors.black),
               ),
            Icon(Icons.quiz, size: 100, color: Colors.redAccent),
            const SizedBox(height: 20),
            CircularProgressIndicator(
              color: Colors.white,
            ),
            const SizedBox(height: 20),
            Text(
              'Please wiat for while',
              style: TextStyle(fontSize:  24, color: Colors.black),
            )
          ],
        ),
      ),
    );
  }
}
