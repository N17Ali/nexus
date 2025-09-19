import 'package:flutter/material.dart';

const Color _primaryRed = Color(0xFFB22234);
const Color _onPrimary = Color(0xFFFFFFFF);
const Color _secondaryBlack = Color(0xFF333333);
const Color _onSecondary = Color(0xFFF2F2F2);
const Color _backgroundColor = Color(0xFFF2F2F2);
const Color _surfaceColor = Color(0xFFFFFFFF);
const Color _onSurface = _secondaryBlack;
const Color _greenColor = Color(0xFF1ABC9C);
const Color _errorColor = Color(0xFFDC3545);
const Color _borderGrey = Color(0xFFE0E0E0);
const Color _disabledColor = Color(0xFFBDBDBD);
const Color _darkBackgroundColor = Color(0xFF121212);
const Color _darkSurfaceColor = Color(0xFF1E1E1E);
const Color _onDarkSurface = Color(0xFFF2F2F2);
const Color _darkBorderColor = Color(0xFF3A3A3A);
const Color _darkDisabledColor = Color(0xFF555555);

final ThemeData lightTheme = ThemeData(
  colorScheme: const ColorScheme.light(
    primary: _primaryRed,
    onPrimary: _onPrimary,
    secondary: _secondaryBlack,
    onSecondary: _onSecondary,
    tertiary: _greenColor,
    onTertiary: _onPrimary,
    surface: _surfaceColor,
    onSurface: _onSurface,
    error: _errorColor,
    onError: _onPrimary,
  ),
  scaffoldBackgroundColor: _backgroundColor,
  fontFamily: 'Vazirmatn',
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: _onSurface,
    ),
    headlineMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: _onSurface,
    ),
    headlineSmall: TextStyle(fontWeight: FontWeight.w600, color: _onSurface),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: _onSurface,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: _onSurface,
    ),
    bodySmall: TextStyle(fontWeight: FontWeight.normal, color: _onSurface),
    labelLarge: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: _primaryRed,
    ),
  ),
  cardColor: _surfaceColor,
  cardTheme: CardThemeData(
    color: _backgroundColor,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: _backgroundColor,
    elevation: 0,
    iconTheme: IconThemeData(color: _onSurface),
    titleTextStyle: TextStyle(
      fontFamily: 'Vazirmatn',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: _onSurface,
    ),
  ),
  navigationRailTheme: const NavigationRailThemeData(
    backgroundColor: _backgroundColor,
    elevation: 0,
    unselectedIconTheme: IconThemeData(color: _onSurface),
    unselectedLabelTextStyle: TextStyle(color: _onSurface),
    selectedIconTheme: IconThemeData(color: _onPrimary),
    selectedLabelTextStyle: TextStyle(color: _onSurface),
    indicatorColor: _primaryRed,
  ),
  iconButtonTheme: IconButtonThemeData(
    style: ButtonStyle(
      iconColor: WidgetStateProperty.resolveWith<Color>((_) => _onSurface),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) return _disabledColor;
        if (states.contains(WidgetState.pressed)) {
          return _primaryRed.withValues(alpha: 0.8);
        }
        return _primaryRed;
      }),
      foregroundColor: WidgetStateProperty.all(_onPrimary),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
      ),
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
  ),
  switchTheme: SwitchThemeData(
    splashRadius: 0,
    thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.disabled)) return Colors.grey.shade400;
      return Colors.white;
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.disabled)) return Colors.grey.shade300;
      if (states.contains(WidgetState.selected)) {
        return _primaryRed;
      }
      return Colors.grey.shade300;
    }),
    overlayColor: WidgetStateProperty.all(Colors.transparent),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: _surfaceColor,
    labelStyle: const TextStyle(color: _onSurface),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(24.0),
      borderSide: const BorderSide(color: _borderGrey),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(24.0),
      borderSide: const BorderSide(color: _borderGrey),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(24.0),
      borderSide: const BorderSide(color: _primaryRed),
    ),
  ),
);

final ThemeData darkTheme = ThemeData(
  useMaterial3: true,
  brightness: Brightness.dark,
  colorScheme: const ColorScheme.dark(
    primary: _primaryRed,
    onPrimary: _onPrimary,
    secondary: _secondaryBlack,
    onSecondary: _onPrimary,
    tertiary: _greenColor,
    onTertiary: _onPrimary,
    surface: _darkSurfaceColor,
    onSurface: _onDarkSurface,
    error: _errorColor,
    onError: _onPrimary,
  ),
  scaffoldBackgroundColor: _darkBackgroundColor,
  fontFamily: 'Vazirmatn',
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.bold,
      color: _onDarkSurface,
    ),
    headlineMedium: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.w600,
      color: _onDarkSurface,
    ),
    titleLarge: TextStyle(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: _onDarkSurface,
    ),
    bodyMedium: TextStyle(
      fontSize: 14,
      fontWeight: FontWeight.normal,
      color: _onDarkSurface,
    ),
    labelLarge: TextStyle(
      fontSize: 12,
      fontWeight: FontWeight.w500,
      color: _primaryRed,
    ),
  ),
  cardColor: _darkSurfaceColor,
  cardTheme: CardThemeData(
    color: _darkBackgroundColor,
    elevation: 0,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: _darkBackgroundColor,
    elevation: 0,
    iconTheme: IconThemeData(color: _onDarkSurface),
    titleTextStyle: TextStyle(
      fontFamily: 'Vazirmatn',
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: _onDarkSurface,
    ),
  ),
  navigationRailTheme: const NavigationRailThemeData(
    backgroundColor: _darkBackgroundColor,
    elevation: 0,
    unselectedIconTheme: IconThemeData(color: _onDarkSurface),
    unselectedLabelTextStyle: TextStyle(color: _onDarkSurface),
    selectedIconTheme: IconThemeData(color: _onPrimary),
    selectedLabelTextStyle: TextStyle(color: _onDarkSurface),
    indicatorColor: _primaryRed,
  ),
  iconButtonTheme: IconButtonThemeData(
    style: ButtonStyle(
      iconColor: WidgetStateProperty.resolveWith<Color>((_) => _onDarkSurface),
    ),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ButtonStyle(
      backgroundColor: WidgetStateProperty.resolveWith<Color>((states) {
        if (states.contains(WidgetState.disabled)) return _darkDisabledColor;
        if (states.contains(WidgetState.pressed)) {
          return _primaryRed.withValues(alpha: 0.8);
        }
        return _primaryRed;
      }),
      foregroundColor: WidgetStateProperty.all(_onPrimary),
      shape: WidgetStateProperty.all(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(24.0)),
      ),
      padding: WidgetStateProperty.all(
        const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
      ),
    ),
  ),
  switchTheme: SwitchThemeData(
    thumbColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.disabled)) return Colors.grey.shade400;
      return Colors.white;
    }),
    trackColor: WidgetStateProperty.resolveWith<Color>((states) {
      if (states.contains(WidgetState.disabled)) return Colors.grey.shade300;
      if (states.contains(WidgetState.selected)) {
        return _primaryRed;
      }
      return Colors.grey.shade400;
    }),
    overlayColor: WidgetStateProperty.all(Colors.transparent),
  ),
  inputDecorationTheme: InputDecorationTheme(
    filled: true,
    fillColor: _darkSurfaceColor,
    labelStyle: const TextStyle(color: _onDarkSurface),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(24.0),
      borderSide: const BorderSide(color: _darkBorderColor),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(24.0),
      borderSide: const BorderSide(color: _darkBorderColor),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(24.0),
      borderSide: const BorderSide(color: _primaryRed),
    ),
  ),
);
