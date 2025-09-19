import 'package:flutter/material.dart';
import 'package:nexus/features/settings/domain/repositories/theme_repository.dart';

class SetTheme {
  final ThemeRepository repository;
  SetTheme(this.repository);

  Future<void> call(ThemeMode theme) async {
    await repository.setTheme(theme);
  }
}
