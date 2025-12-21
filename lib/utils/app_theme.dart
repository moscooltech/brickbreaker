import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static final ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF1A1A2E),
    primaryColor: const Color(0xFFE94560),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFFE94560),
      secondary: Color(0xFF0F3460),
      surface: Color(0xFF16213E),
      background: Color(0xFF1A1A2E),
    ),
    textTheme: GoogleFonts.pressStart2pTextTheme(ThemeData.dark().textTheme),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: const Color(0xFFE94560),
        foregroundColor: Colors.white,
        textStyle: GoogleFonts.pressStart2p(fontSize: 16),
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
      ),
    ),
  );
}
