// lib/core/language/cubit/language_state.dart

import 'package:equatable/equatable.dart';



class LanguageState extends Equatable {
  final String languageCode;

  const LanguageState({
    required this.languageCode,
  });

  factory LanguageState.initial() {
    return const LanguageState(languageCode: 'en');
  }

  LanguageState copyWith({
    String? languageCode,
  }) {
    return LanguageState(
      languageCode: languageCode ?? this.languageCode,
    );
  }

  @override
  List<Object> get props => [languageCode];
}
