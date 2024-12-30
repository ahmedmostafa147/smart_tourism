import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../services/language_cache.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeMode> {
  final AppCache appCache;

  ThemeCubit(this.appCache) : super(appCache.getThemeMode());

  void toggleTheme() {
    final newThemeMode = state == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    emit(newThemeMode);
    appCache.setThemeMode(newThemeMode);
  }

  void setSystemTheme() {
    emit(ThemeMode.system);
    appCache.setThemeMode(ThemeMode.system);
  }
}