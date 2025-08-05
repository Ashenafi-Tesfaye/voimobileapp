import 'package:flutter/material.dart';

class AppTheme {
  // Colors from the HTML designs
  static const Color navy = Color(0xFF002d62);
  static const Color gold = Color(0xFFffcc00);
  static const Color background = Color(0xFFf5f7fa);
  static const Color surface = Color(0xFFffffff);
  static const Color textColor = Color(0xFF212121);
  static const Color mediumGray = Color(0xFFe0e0e0);

  // Badge colors
  static const Color badgeSilver = Color(0xFF607d8b);
  static const Color badgeAmber = Color(0xFFf57c00);
  static const Color badgeStolen = Color(0xFFc62828);
  static const Color badgeWarrant = Color(0xFF6a1b9a);

  static ThemeData get theme {
    return ThemeData(
      primarySwatch: MaterialColor(navy.value, {
        50: navy.withOpacity(0.1),
        100: navy.withOpacity(0.2),
        200: navy.withOpacity(0.3),
        300: navy.withOpacity(0.4),
        400: navy.withOpacity(0.5),
        500: navy,
        600: navy.withOpacity(0.7),
        700: navy.withOpacity(0.8),
        800: navy.withOpacity(0.9),
        900: navy,
      }),
      primaryColor: navy,
      scaffoldBackgroundColor: background,
      fontFamily: 'Roboto',

      appBarTheme: const AppBarTheme(
        backgroundColor: navy,
        foregroundColor: Colors.white,
        elevation: 2,
        titleTextStyle: TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
      ),

      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: navy,
          foregroundColor: gold,
          padding: const EdgeInsets.symmetric(vertical: 14),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          textStyle: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
        ),
      ),

      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0x000ffccc)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: navy, width: 2),
        ),
        contentPadding: const EdgeInsets.all(12),
        filled: true,
        fillColor: surface,
      ),

      cardTheme: const CardThemeData(
        color: surface,
        elevation: 2,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      ),

      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: navy,
        selectedItemColor: gold,
        unselectedItemColor: Colors.white70,
        type: BottomNavigationBarType.fixed,
        elevation: 8,
      ),
    );
  }

  static Color getReasonColor(String reason) {
    switch (reason.toLowerCase()) {
      case 'silver alert':
        return badgeSilver;
      case 'amber alert':
        return badgeAmber;
      case 'stolen':
        return badgeStolen;
      case 'arrest warrant':
        return badgeWarrant;
      default:
        return mediumGray;
    }
  }
}
