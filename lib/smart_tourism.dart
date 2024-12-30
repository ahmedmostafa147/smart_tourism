import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/lang/local_cubit/language_cubit.dart';
import 'core/router/app_router.dart';
import 'core/services/language_cache.dart';
import 'core/theme/app_theme_style.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'injection_container.dart' as di;

class SmartTourism extends StatelessWidget {
  const SmartTourism({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      builder: (context, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
              create: (_) => di.sl<ThemeCubit>(),
            ),
            BlocProvider(
              create: (_) => di.sl<LanguageCubit>(),
            ),
          ],
          child: const AppWrapper(),
        );
      },
    );
  }
}

class AppWrapper extends StatelessWidget {
  const AppWrapper({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    {
      return BlocBuilder<LanguageCubit, String>(
        builder: (context, languageCode) {
          final appCache = di.sl<AppCache>();
          final themeMode = appCache.getThemeMode();
          final languageCode = appCache.getLanguage();
          return MaterialApp.router(
            debugShowCheckedModeBanner: false,
            title: 'Smart Tourism',
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: Locale(languageCode),
            theme: AppThemeLight.buildTheme(languageCode),
            darkTheme: AppThemeDark.buildTheme(languageCode),
            themeMode: themeMode,
            routerConfig: AppRouter.router,
          );
        },
      );
    }
  }
}
