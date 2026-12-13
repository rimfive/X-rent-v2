import 'package:flutter/material.dart';

class AppTheme {
static const Color rouge = Color(0xFFC8381E);
static const Color gris = Color(0xFFF2F3F5);
static const Color texteSecondaire = Color(0xFF6B7280);

static ThemeData get theme => ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: rouge, primary: rouge),
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: const AppBarTheme(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
        ),
        inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: gris,
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide.none,
        ),
        ),
        filledButtonTheme: FilledButtonThemeData(
        style: FilledButton.styleFrom(
            minimumSize: const Size.fromHeight(52),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        ),
    );
}
