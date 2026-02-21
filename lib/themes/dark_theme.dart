import 'package:flutter/material.dart';

const _darkColorScheme = ColorScheme(
  brightness: Brightness.dark,
  primary: Color(0xFF3D5CFF),
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xFF3D5CFF),
  onPrimaryContainer: Color(0xFFE8ECFF),
  secondary: Color(0xFF8A8FA8),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xff2F2F42),
  onSecondaryContainer: Color(0xFFE4E6F2),
  tertiary: Color(0xFFB8C1FF),
  onTertiary: Color(0xFF1C1B2E),
  tertiaryContainer: Color(0xFF3D4172),
  onTertiaryContainer: Color(0xFFE9ECFF),
  error: Color(0xFFFF6B6B),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFF4A1F2A),
  onErrorContainer: Color(0xFFFFDADB),
  surface: Color(0xff1F1F39),
  onSurface: Color(0xFFEAEAF2),
  onSurfaceVariant: Color(0xFFB7B9C9),
  outline: Color(0xFF5B5F78),
  outlineVariant: Color(0xFF3C3F58),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFFE6E6F0),
  onInverseSurface: Color(0xFF1C1B2E),
  inversePrimary: Color(0xFF7A90FF),
  surfaceTint: Color(0xFF3D5CFF),
);

final darkTheme = ThemeData(
  colorScheme: _darkColorScheme,
  textTheme: ThemeData.dark().textTheme.apply(
    bodyColor: _darkColorScheme.onSurface,
    displayColor: _darkColorScheme.onSurface,
    fontFamily: "Poppins",
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(_darkColorScheme.primary),
      foregroundColor: WidgetStatePropertyAll(_darkColorScheme.onPrimary),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
      ),
    ),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: _darkColorScheme.secondaryContainer,
    labelStyle: TextStyle(color: _darkColorScheme.onSurfaceVariant),
    hintStyle: TextStyle(color: _darkColorScheme.onSurfaceVariant),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _darkColorScheme.outlineVariant),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _darkColorScheme.outlineVariant),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _darkColorScheme.primary, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _darkColorScheme.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _darkColorScheme.error, width: 1.5),
    ),
    contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: _darkColorScheme.primary,
      foregroundColor: _darkColorScheme.onPrimary,
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    fillColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? _darkColorScheme.primary
          : _darkColorScheme.surfaceContainerHighest,
    ),
    checkColor: WidgetStateProperty.all(_darkColorScheme.onPrimary),
    side: BorderSide(color: _darkColorScheme.outlineVariant),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: _darkColorScheme.surface,
    foregroundColor: _darkColorScheme.onSurface,
    elevation: 0,
  ),
  cardTheme: CardThemeData(
    color: _darkColorScheme.surface,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
  ),
);
