import 'package:material_ui/material_ui.dart';

class AppTheme {
  AppTheme._();

  static const navy = Color(0xFF13233B);
  static const blue = Color(0xFF2563EB);
  static const muted = Color(0xFF637187);
  static const placeholder = Color(0xFF8994A6);
  static const border = Color(0xFFE4E9F0);
  static const inactive = Color(0xFFB0BACC);
  static const surfaceMuted = Color(0xFFF6F8FB);
  static const safetySurface = Color(0xFFEFF5FF);
  static const error = Color(0xFFB3261E);

  static final ThemeData light = ThemeData(
    colorScheme: ColorScheme.fromSeed(seedColor: blue, surface: Colors.white)
        .copyWith(
          primary: blue,
          onPrimary: Colors.white,
          onSurface: navy,
          error: error,
        ),
    scaffoldBackgroundColor: Colors.white,
    textTheme: const TextTheme(
      displaySmall: TextStyle(
        color: navy,
        fontSize: 32,
        height: 1.15,
        fontWeight: FontWeight.w600,
      ),
      headlineSmall: TextStyle(
        color: navy,
        fontSize: 28,
        height: 1.25,
        fontWeight: FontWeight.w600,
      ),
      titleLarge: TextStyle(
        color: navy,
        fontSize: 23,
        fontWeight: FontWeight.w400,
      ),
      bodyLarge: TextStyle(color: navy, fontSize: 16),
      bodyMedium: TextStyle(color: muted, fontSize: 14, height: 1.5),
      bodySmall: TextStyle(color: muted, fontSize: 12),
      labelLarge: TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
    ),
    textSelectionTheme: const TextSelectionThemeData(cursorColor: blue),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: blue,
        foregroundColor: Colors.white,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: blue,
        side: const BorderSide(color: border),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(foregroundColor: blue),
    ),
    inputDecorationTheme: InputDecorationTheme(
      hintStyle: const TextStyle(color: placeholder, fontSize: 16),
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: border),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: blue),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: error),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: error, width: 2),
      ),
    ),
  );
}
