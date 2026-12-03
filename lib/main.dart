import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const CriptaGamerApp());
}

class CriptaGamerApp extends StatelessWidget {
  const CriptaGamerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'La Cripta Gamer',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF7B2FBE),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF1A1A2E),
        fontFamily: 'Segoe UI',
      ),
      home: const LoginScreen(),
    );
  }
}
