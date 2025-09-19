import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:nexus/features/settings/domain/usecases/get_theme.dart';
import 'package:nexus/features/settings/domain/usecases/set_theme.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final GetTheme getTheme;
  final SetTheme setTheme;

  ThemeCubit({required this.getTheme, required this.setTheme})
    : super(ThemeMode.light);

  Future<void> loadTheme() async {
    final themeMode = await getTheme();
    emit(themeMode);
  }

  Future<void> toggleTheme() async {
    final newThemeMode = state == ThemeMode.dark
        ? ThemeMode.light
        : ThemeMode.dark;
    await setTheme(newThemeMode);
    emit(newThemeMode);
  }
}
