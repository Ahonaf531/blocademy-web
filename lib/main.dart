import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'screens/welcome_page.dart';

void main() {
  runApp(const BlocademyApp());
}

class BlocademyApp extends StatelessWidget {
  const BlocademyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Blocademy - Smart School Management Platform',
      theme: ThemeData(
        primaryColor: const Color(0xFF1A237E),
        colorScheme: const ColorScheme.light(
          primary: Color(0xFF1A237E),
          secondary: Color(0xFFFFD700),
          tertiary: Color(0xFF4CAF50),
          background: Color(0xFFFDF6EC),
          surface: Color(0xFFFFFFFF),
        ),
        fontFamily: GoogleFonts.poppins().fontFamily,
        useMaterial3: true,
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF1A237E),
          foregroundColor: Colors.white,
          elevation: 4,
          centerTitle: true,
          titleTextStyle: GoogleFonts.poppins(
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      home: const WelcomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}