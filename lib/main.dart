import 'package:flutter/material.dart';
import 'package:schemehub_app/features/onboarding/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SchemeHub',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFDFCF0), // Milk color
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF00311F), // Pine color
          primary: const Color(0xFF00311F),
          surface: const Color(0xFFFDFCF0),
        ),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}
