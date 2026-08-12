import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color primaryGreen = Color(0xFF2E6F40);
  static const Color accentGreen = Color(0xFF8DC63F);
  static const Color darkText = Color(0xFF1E293B);
  static const Color lightBg = Color(0xFFF8FAFC);

  static ThemeData get lightTheme {
    return ThemeData(
      scaffoldBackgroundColor: Colors.white,
      textTheme: GoogleFonts.interTextTheme(),
      colorScheme: const ColorScheme.light(
        primary: primaryGreen,
        secondary: accentGreen,
      ),
    );
  }
}
