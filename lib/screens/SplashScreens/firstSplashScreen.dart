import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:citi_guide/Constants/constants.dart';
import 'package:citi_guide/screens/SplashScreens/secondSplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:page_transition/page_transition.dart';

class FirstSplashScreen extends StatelessWidget {
  const FirstSplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return AnimatedSplashScreen(
      splash: 'assets/images/secondSplashScreenVector.png',
      nextScreen: const SecondSplashScreen(),
      splashTransition: SplashTransition.scaleTransition,
      duration: 100,
      backgroundColor: Constants.backgroundColor, // ✅ White background
      // Optional: add a gradient background for a more luxurious feel
      // You can wrap with a Container having gradient, but animated_splash_screen doesn't support that directly.
      // Instead, you can set splash to a widget if needed.
    );
  }
}