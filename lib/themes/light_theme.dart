import 'package:flutter/material.dart';

const _lightColorScheme = ColorScheme(
  brightness: Brightness.light,
  primary: Color(0xFF3D5CFF),
  onPrimary: Color(0xFFFFFFFF),
  primaryContainer: Color(0xffffffff),
  onPrimaryContainer: Color(0xFF17206A),
  secondary: Color(0xFF8A8FA8),
  onSecondary: Color(0xFFFFFFFF),
  secondaryContainer: Color(0xFFE7E9F3),
  onSecondaryContainer: Color(0xFF2B2E44),
  tertiary: Color(0xffe2e7ff),
  onTertiary: Color(0xFFFFFFFF),
  tertiaryContainer: Color(0xFFE4E6F7),
  onTertiaryContainer: Color(0xFF1F2250),
  error: Color(0xFFB3261E),
  onError: Color(0xFFFFFFFF),
  errorContainer: Color(0xFFF9DEDC),
  onErrorContainer: Color(0xFF410E0B),
  surface: Color(0xFFFFFFFF),
  onSurface: Color(0xFF1E1F2E),
  onSurfaceVariant: Color(0xFF7A7F95),
  outline: Color(0xFFC7CAD8),
  outlineVariant: Color(0xFFE4E6F0),
  shadow: Color(0xFF000000),
  scrim: Color(0xFF000000),
  inverseSurface: Color(0xFF2B2A40),
  onInverseSurface: Color(0xFFF3F3F7),
  inversePrimary: Color(0xFF7A90FF),
  surfaceTint: Color(0xFF3D5CFF),
);

final lightTheme = ThemeData(
  colorScheme: _lightColorScheme,
  scaffoldBackgroundColor: const Color(0xFFF2F3F7),
  textTheme: ThemeData.light().textTheme.apply(
    bodyColor: _lightColorScheme.onSurface,
    displayColor: _lightColorScheme.onSurface,
    fontFamily: "Poppins",
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: _lightColorScheme.surface,
    labelStyle: TextStyle(color: _lightColorScheme.onSurfaceVariant),
    hintStyle: TextStyle(color: _lightColorScheme.onSurfaceVariant),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _lightColorScheme.outline),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _lightColorScheme.outline),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _lightColorScheme.primary, width: 1.5),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _lightColorScheme.error),
    ),
    focusedErrorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: BorderSide(color: _lightColorScheme.error, width: 1.5),
    ),
    contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
  ),
  textButtonTheme: TextButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStatePropertyAll(_lightColorScheme.primary),
      foregroundColor: WidgetStatePropertyAll(_lightColorScheme.onPrimary),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadiusGeometry.circular(12)),
      ),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: _lightColorScheme.primary,
      foregroundColor: _lightColorScheme.onPrimary,
      shape: const StadiumBorder(),
      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 18),
      textStyle: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
    ),
  ),
  checkboxTheme: CheckboxThemeData(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4)),
    fillColor: WidgetStateProperty.resolveWith(
      (states) => states.contains(WidgetState.selected)
          ? _lightColorScheme.primary
          : _lightColorScheme.surface,
    ),
    checkColor: WidgetStateProperty.all(_lightColorScheme.onPrimary),
    side: BorderSide(color: _lightColorScheme.outline),
  ),
  appBarTheme: AppBarTheme(
    backgroundColor: _lightColorScheme.surface,
    foregroundColor: _lightColorScheme.onSurface,
    elevation: 0,
  ),
  cardTheme: CardThemeData(
    color: _lightColorScheme.surface,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
  ),
);
