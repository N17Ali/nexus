import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_it/get_it.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:nexus/core/network/dio_interceptor.dart';
import 'package:nexus/core/network/error_interceptor.dart';
import 'package:nexus/features/auth/data/datasources/auth_local_data_source.dart';
import 'package:nexus/features/auth/data/datasources/auth_remote_data_source.dart';
import 'package:nexus/features/auth/data/repositories/auth_repository_impl.dart';
import 'package:nexus/features/auth/domain/repositories/auth_repository.dart';
import 'package:nexus/features/auth/domain/usecases/login.dart';
import 'package:nexus/features/auth/domain/usecases/logout.dart';
import 'package:nexus/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:nexus/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:nexus/features/production/data/datasources/production_remote_data_source.dart';
import 'package:nexus/features/production/data/repositories/production_repository_impl.dart';
import 'package:nexus/features/production/domain/repositories/production_repository.dart';
import 'package:nexus/features/production/domain/usecases/create_production_entry.dart';
import 'package:nexus/features/production/domain/usecases/delete_production_entry.dart';
import 'package:nexus/features/production/domain/usecases/get_production_entries.dart';
import 'package:nexus/features/production/domain/usecases/update_production_entry.dart';
import 'package:nexus/features/production/presentation/cubit/production_cubit.dart';
import 'package:nexus/features/settings/data/repositories/theme_repository_impl.dart';
import 'package:nexus/features/settings/domain/repositories/theme_repository.dart';
import 'package:nexus/features/settings/domain/usecases/get_theme.dart';
import 'package:nexus/features/settings/domain/usecases/set_theme.dart';
import 'package:nexus/features/settings/presentation/cubit/theme_cubit.dart';
import 'package:nexus/features/sites/data/datasources/site_remote_data_source.dart';
import 'package:nexus/features/sites/data/repositories/site_repository_impl.dart';
import 'package:nexus/features/sites/domain/repositories/site_repository.dart';
import 'package:nexus/features/sites/domain/usecases/create_site.dart';
import 'package:nexus/features/sites/domain/usecases/get_sites.dart';
import 'package:nexus/features/sites/domain/usecases/update_site.dart';
import 'package:nexus/features/sites/presentation/cubit/sites_cubit.dart';
import 'package:nexus/features/users/data/datasources/user_remote_data_source.dart';
import 'package:nexus/features/users/data/repositories/user_repository_impl.dart';
import 'package:nexus/features/users/domain/repositories/user_repository.dart';
import 'package:nexus/features/users/domain/usecases/create_user.dart';
import 'package:nexus/features/users/domain/usecases/get_all_permissions.dart';
import 'package:nexus/features/users/domain/usecases/get_users.dart';
import 'package:nexus/features/users/domain/usecases/update_user.dart';
import 'package:nexus/features/users/presentation/cubit/users_cubit.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupDI() async {
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerSingleton(sharedPreferences);

  getIt.registerLazySingleton<AuthRemoteDataSource>(
    () => AuthRemoteDataSourceImpl(dio: getIt()),
  );
  getIt.registerLazySingleton<AuthLocalDataSource>(
    () => AuthLocalDataSourceImpl(sharedPreferences: getIt()),
  );
  getIt.registerLazySingleton<AuthRepository>(
    () =>
        AuthRepositoryImpl(remoteDataSource: getIt(), localDataSource: getIt()),
  );

  getIt.registerLazySingleton<Dio>(() {
    final baseUrl = dotenv.env['API_BASE_URL'];
    if (baseUrl == null) {
      throw Exception('API_BASE_URL not found in .env file');
    }

    final dio = Dio(BaseOptions(baseUrl: baseUrl));
    dio.interceptors.add(AuthInterceptor());
    dio.interceptors.add(ErrorInterceptor());

    if (kDebugMode) {
      dio.interceptors.add(
        PrettyDioLogger(
          requestHeader: true,
          requestBody: true,
          responseBody: true,
          responseHeader: false,
          error: true,
          compact: true,
          maxWidth: 90,
        ),
      );
    }
    return dio;
  });

  getIt.registerLazySingleton(() => Login(getIt()));
  getIt.registerLazySingleton(() => Logout(getIt()));
  getIt.registerLazySingleton(
    () => AuthCubit(
      loginUseCase: getIt(),
      logoutUseCase: getIt(),
      authRepository: getIt(),
    ),
  );

  getIt.registerLazySingleton<ThemeRepository>(
    () => ThemeRepositoryImpl(sharedPreferences: getIt()),
  );
  getIt.registerLazySingleton(() => GetTheme(getIt()));
  getIt.registerLazySingleton(() => SetTheme(getIt()));
  getIt.registerFactory(() => ThemeCubit(getTheme: getIt(), setTheme: getIt()));

  getIt.registerLazySingleton<SiteRemoteDataSource>(
    () => SiteRemoteDataSourceImpl(dio: getIt()),
  );
  getIt.registerLazySingleton<SiteRepository>(
    () => SiteRepositoryImpl(remoteDataSource: getIt()),
  );
  getIt.registerLazySingleton(() => GetSites(getIt()));
  getIt.registerLazySingleton(() => CreateSite(getIt()));
  getIt.registerLazySingleton(() => UpdateSite(getIt()));
  getIt.registerFactory(
    () =>
        SitesCubit(getSites: getIt(), createSite: getIt(), updateSite: getIt()),
  );

  getIt.registerLazySingleton<ProductionRemoteDataSource>(
    () => ProductionRemoteDataSourceImpl(dio: getIt()),
  );
  getIt.registerLazySingleton<ProductionRepository>(
    () => ProductionRepositoryImpl(remoteDataSource: getIt()),
  );
  getIt.registerLazySingleton(() => GetProductionEntries(getIt()));
  getIt.registerLazySingleton(() => CreateProductionEntry(getIt()));
  getIt.registerLazySingleton(() => UpdateProductionEntry(getIt()));
  getIt.registerLazySingleton(() => DeleteProductionEntry(getIt()));
  getIt.registerFactory(
    () => ProductionCubit(
      getProductionEntries: getIt(),
      createProductionEntry: getIt(),
      updateProductionEntry: getIt(),
      deleteProductionEntry: getIt(),
    ),
  );

  getIt.registerLazySingleton<UserRemoteDataSource>(
    () => UserRemoteDataSourceImpl(dio: getIt()),
  );
  getIt.registerLazySingleton<UserRepository>(
    () => UserRepositoryImpl(remoteDataSource: getIt()),
  );
  getIt.registerLazySingleton(() => GetUsers(getIt()));
  getIt.registerLazySingleton(() => CreateUser(getIt()));
  getIt.registerLazySingleton(() => UpdateUser(getIt()));
  getIt.registerLazySingleton(() => GetAllPermissions(getIt()));
  getIt.registerFactory(
    () => UsersCubit(
      getUsers: getIt(),
      createUser: getIt(),
      updateUser: getIt(),
      getAllPermissions: getIt(),
    ),
  );

  getIt.registerFactory(() => DashboardCubit(getProductionEntries: getIt()));
}
