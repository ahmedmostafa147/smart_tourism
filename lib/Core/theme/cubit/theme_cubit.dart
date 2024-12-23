// lib/core/theme/cubit/theme_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:smart_tourism/Core/utils/language_cache.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  final AppCache _cache;

  ThemeCubit(this._cache) : super(ThemeState.initial()) {
    _loadTheme();
  }

  void _loadTheme() {
    final isDark = _cache.getDarkMode();
    emit(state.copyWith(isDarkMode: isDark));
  }

  void toggleTheme() {
    final isDark = !state.isDarkMode;
    _cache.setDarkMode(isDark);
    emit(state.copyWith(isDarkMode: isDark));
  }
}

// theme_state.dart remains the same as before