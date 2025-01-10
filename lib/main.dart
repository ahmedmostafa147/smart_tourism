import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_tourism/core/utils/bloc_observer.dart';

import 'firebase_options.dart';
import 'injection_container.dart' as di;
import 'smart_tourism.dart';

void main() async {
  // Ensure Flutter binding is initialized
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Firebase
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // Initialize localization
  await EasyLocalization.ensureInitialized();

  // Initialize dependency injection
  await di.init();

  // Set up Bloc observer for debugging
  Bloc.observer = SimpleBlocObserver();

  // Run the app with localization support
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: SmartTourism(),
    ),
  );
}
