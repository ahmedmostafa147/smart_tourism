import 'package:flutter_bloc/flutter_bloc.dart';
import '../../services/language_cache.dart';

class LanguageCubit extends Cubit<String> {
  final AppCache appCache;

  LanguageCubit(this.appCache)
      : super(appCache.getLanguage() ?? 'en'); // Default to 'en'

  void changeLanguage(String languageCode) {
    emit(languageCode);
    appCache.setLanguage(languageCode);
  }
}
