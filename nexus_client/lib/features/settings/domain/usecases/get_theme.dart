import 'package:flutter/material.dart';
import 'package:nexus/features/settings/domain/repositories/theme_repository.dart';

class GetTheme {
  final ThemeRepository repository;
  GetTheme(this.repository);

  Future<ThemeMode> call() async {
    return await repository.getTheme();
  }
}
