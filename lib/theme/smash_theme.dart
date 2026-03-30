import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

abstract class SmashColors {
  static const Color navyDark = Color(0xFF0D1133);
  static const Color navyMid = Color(0xFF1A1F3A);
  static const Color navyDeep = Color(0xFF1A0D2E);
  static const Color gold = Color(0xFFC8A84B);
  static const Color goldBright = Color(0xFFE8C44A);
  static const Color goldDark = Color(0xFFB8941A);
  static const Color goldScore = Color(0xFFD4A017);
  static const Color hotPink = Color(0xFFE8196A);
  static const Color deepPurple = Color(0xFF6B1A8A);
  static const Color teal = Color(0xFF4ECDC4);
  static const Color slatePanel = Color(0xFF1E2235);
  static const Color redBadge = Color(0xFFCC2200);
  static const Color mapBrown = Color(0xFF2D1A0A);
  static const Color routePanel = Color(0xFF1A1530);
  static const Color dividerColor = Color(0xFF2A2F5A);
}

class SmashTheme {
  static ThemeData get darkTheme {
    return ThemeData(
      brightness: Brightness.dark,
      scaffoldBackgroundColor: SmashColors.navyDark,
      colorScheme: const ColorScheme.dark(
        primary: SmashColors.gold,
        secondary: SmashColors.teal,
        surface: SmashColors.navyMid,
      ),
      textTheme: GoogleFonts.rajdhaniTextTheme(
        ThemeData.dark().textTheme,
      ),
      useMaterial3: true,
    );
  }

  static TextStyle headerStyle({double fontSize = 22}) {
    return GoogleFonts.rajdhani(
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      letterSpacing: 1.5,
    );
  }

  static TextStyle goldLabelStyle({double fontSize = 14}) {
    return GoogleFonts.rajdhani(
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      color: SmashColors.gold,
      letterSpacing: 1.2,
    );
  }

  static TextStyle tealLabelStyle({double fontSize = 14}) {
    return GoogleFonts.rajdhani(
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      color: SmashColors.teal,
      letterSpacing: 0.5,
    );
  }

  static TextStyle scoreStyle({double fontSize = 22}) {
    return GoogleFonts.rajdhani(
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      letterSpacing: 0.5,
    );
  }

  static TextStyle characterNameStyle({double fontSize = 9}) {
    return GoogleFonts.rajdhani(
      fontSize: fontSize,
      fontWeight: FontWeight.bold,
      color: Colors.white,
      letterSpacing: 0.3,
      height: 1.1,
      shadows: const [
        Shadow(offset: Offset(1, 1), blurRadius: 2, color: Colors.black),
        Shadow(offset: Offset(-1, -1), blurRadius: 2, color: Colors.black),
      ],
    );
  }
}
