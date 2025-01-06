import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'View/auth/presentation/login/cubit/login_cubit.dart';
import 'View/coumminty/presentation/messages/cubit/messages_cubit.dart';
import 'core/services/database_service.dart';

import 'View/coumminty/presentation/chat/cubit/chats_cubit.dart';
import 'core/services/firebase_auth_service.dart';
import 'core/services/firebase_database_service.dart';
import 'core/services/language_cache.dart';
import 'core/theme/cubit/theme_cubit.dart';
import 'core/lang/local_cubit/language_cubit.dart';

import 'View/auth/data/repos/auth_repo_impl.dart';
import 'View/auth/domain/repo/auth_repo.dart';
import 'View/coumminty/data/repos/comunity_repo_impl.dart';
import 'View/coumminty/domain/repo/comunity_repo.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! External Dependencies
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  sl.registerLazySingleton(() => FirebaseAuth.instance);
  sl.registerLazySingleton(() => FirebaseFirestore.instance);

  //! Core
  final appCache = AppCache();
  await appCache.init();
  sl.registerLazySingleton<AppCache>(() => appCache);

  //! Services
  sl.registerLazySingleton<DatabaseService>(() => FirestoreDatabaseService());
  sl.registerLazySingleton<FirebaseAuthService>(
      () => FirebaseAuthService(FirebaseAuth.instance));

  //! Repositories
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl(
      firebaseAuthService: sl<FirebaseAuthService>(),
      databaseService: sl<DatabaseService>()));

  sl.registerLazySingleton<CommunityRepository>(
      () => ComunityRepoImpl(sl<DatabaseService>()));

  //! Cubits/Blocs
  sl.registerFactory(() => ThemeCubit(sl<AppCache>()));
  sl.registerFactory(() => LanguageCubit(sl<AppCache>()));
  sl.registerFactory(() => LoginCubit(sl<AuthRepo>()));

  sl.registerFactory(() {
    return ChatCubit(
      sl<CommunityRepository>(),
      sl<FirebaseAuthService>(),
    );
  });

  sl.registerFactoryParam<MessagesCubit, String, void>(
    (receiverId, _) => MessagesCubit(
      communityRepository: sl<CommunityRepository>(),
      firebaseAuthService: sl<FirebaseAuthService>(),
      receiverId: receiverId,
    ),
  );
}
