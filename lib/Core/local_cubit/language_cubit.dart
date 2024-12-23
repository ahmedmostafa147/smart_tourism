// lib/core/language/cubit/language_cubit.dart



import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_tourism/Core/local_cubit/language_state.dart';
import 'package:smart_tourism/Core/utils/language_cache.dart';


class LanguageCubit extends Cubit<LanguageState> {
  final AppCache _cache;

  LanguageCubit(this._cache) : super(LanguageState.initial()) {
    _loadLanguage();
  }

  void _loadLanguage() {
    final language = _cache.getLanguage();
    emit(state.copyWith(languageCode: language));
  }

  void changeLanguage(String languageCode) {
    _cache.setLanguage(languageCode);
    emit(state.copyWith(languageCode: languageCode));
  }
}

