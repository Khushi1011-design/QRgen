import 'package:flutter/material.dart';
import 'package:scanner/splash_screen.dart';

void main() {
  runApp(QRApp());
}

class QRApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme:ThemeData(
        fontFamily: 'Fontfun', // 👈 Apply Roboto globally
        primaryColor: Color(0xFF1A237E), // Dark Blue
        textTheme: TextTheme(
          bodyMedium: TextStyle(color: Color(0xFF1A237E)), // Dark Grey
          headlineSmall: TextStyle(color: Color(0xFFE53935)), // Red accent
        ),
      ),

        home: SplashScreen(),
    );
  }
}

