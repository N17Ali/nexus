import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:nexus/features/settings/domain/repositories/theme_repository.dart';

class ThemeRepositoryImpl implements ThemeRepository {
  final SharedPreferences sharedPreferences;
  static const String _themeKey = 'app_theme';

  ThemeRepositoryImpl({required this.sharedPreferences});

  @override
  Future<ThemeMode> getTheme() async {
    final themeString = sharedPreferences.getString(_themeKey);
    if (themeString == 'dark') {
      return ThemeMode.dark;
    }
    return ThemeMode.light;
  }

  @override
  Future<void> setTheme(ThemeMode theme) async {
    await sharedPreferences.setString(
      _themeKey,
      theme == ThemeMode.dark ? 'dark' : 'light',
    );
  }
}
