import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'Core/local_cubit/language_cubit.dart';
import 'Core/local_cubit/language_state.dart';
import 'Core/router/app_router.dart';
import 'Core/theme/app_theme.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'injection_container.dart' as di;

// lib/main.dart
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  await di.init();
  Bloc.observer = SimpleBlocObserver();
  runApp(
    EasyLocalization(
      supportedLocales: const [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: const Locale('en'),
      child: SmartTourism(),
    ),
  );
}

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
          child: BlocBuilder<ThemeCubit, ThemeState>(
            builder: (context, themeState) {
              return BlocBuilder<LanguageCubit, LanguageState>(
                builder: (context, languageState) {
                  return MaterialApp.router(
                    debugShowCheckedModeBanner: false,
                    title: 'Smart Tourism',
                    localizationsDelegates: context.localizationDelegates,
                    supportedLocales: context.supportedLocales,
                    locale: Locale(languageState.languageCode),
                    theme: AppTheme.light(languageState.languageCode),
                    darkTheme: AppTheme.dark(languageState.languageCode),
                    themeMode: themeState.isDarkMode
                        ? ThemeMode.dark
                        : ThemeMode.light,
                    routerConfig: AppRouter.router,
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}

class SimpleBlocObserver extends BlocObserver {
  @override
  void onChange(BlocBase bloc, Change change) {
    super.onChange(bloc, change);
    print('${bloc.runtimeType} $change');
  }
}
