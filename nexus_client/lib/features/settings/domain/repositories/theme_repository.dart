import 'package:flutter/material.dart';

abstract class ThemeRepository {
  Future<void> setTheme(ThemeMode theme);
  Future<ThemeMode> getTheme();
}
