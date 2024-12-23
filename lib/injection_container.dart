// lib/injection_container.dart
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:smart_tourism/Core/local_cubit/language_cubit.dart';
import 'package:smart_tourism/Core/network/network_info.dart';
import 'package:smart_tourism/Core/utils/language_cache.dart';
import 'core/theme/cubit/theme_cubit.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Cache
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);
  sl.registerLazySingleton(() => AppCache(sl()));

  // Cubits
  sl.registerFactory(() => ThemeCubit(sl()));
  sl.registerFactory(() => LanguageCubit(sl()));

  // Network
  sl.registerLazySingleton(() => InternetConnectionChecker());
  sl.registerLazySingleton<NetworkInfo>(() => NetworkInfoImpl(sl()));
}
