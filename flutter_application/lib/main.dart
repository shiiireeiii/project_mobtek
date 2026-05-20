import 'package:flutter/material.dart';
import 'screens/login_screen.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'E-Absensi Al-Wasilah',
      theme: ThemeData(
        primaryColor: const Color(0xFF0F5132), // Hijau Islami Premium
        scaffoldBackgroundColor: const Color(0xFFF4F7F5),
        fontFamily: 'Sans-Serif',
        useMaterial3: true,
      ),
      home: const LoginScreen(),
    );
  }
}
