import 'package:flutter/material.dart';

const blue = Color(0xFF003DAF);
const darkBlue = Color(0xFF007BFF);
const skyBlue = Color(0xFF00BAFE);
const navy = Color(0xFF0B1220);
const success = Color(0xFF029646);
const brandGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [blue, darkBlue]);

ThemeData buildTheme(Brightness b) {
  final dark = b == Brightness.dark;
  final bg = dark ? navy : const Color(0xFFF7F9FC);
  final surface = dark ? const Color(0xFF162033) : Colors.white;
  final scheme = ColorScheme.fromSeed(
      seedColor: blue,
      brightness: b,
      primary: dark ? skyBlue : blue,
      surface: surface);
  final shape =
      RoundedRectangleBorder(borderRadius: BorderRadius.circular(16));
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: bg,
    appBarTheme: AppBarTheme(
        backgroundColor: bg, centerTitle: true, scrolledUnderElevation: 0),
    navigationBarTheme: NavigationBarThemeData(backgroundColor: surface),
    filledButtonTheme:
        FilledButtonThemeData(style: FilledButton.styleFrom(shape: shape)),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: surface,
      border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(16)),
    ),
  );
}
