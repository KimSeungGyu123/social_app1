import 'package:flutter/material.dart';
import 'features/auth/screens/landing_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '당이세나',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF10B981),
        scaffoldBackgroundColor: const Color(0xFFF0FDF4),
        useMaterial3: true,
        fontFamily: 'Pretendard',
      ),
      home: const LandingPage(),
    );
  }
}
