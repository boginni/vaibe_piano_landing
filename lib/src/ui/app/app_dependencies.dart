import 'package:dio/dio.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:flutter/services.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../domain/environment_settings.dart';
import '../../domain/repositories/device_runtime_repository.dart';
import '../../domain/repositories/landing_repository.dart';
import '../../external/datasources/bundled_repository_files_datasource.dart';
import '../../external/datasources/device_runtime_datasource.dart';
import '../../external/datasources/github_repository_files_datasource.dart';
import '../../external/datasources/landing_datasource.dart';
import '../../external/interceptors/dio_failure_handling_interceptor.dart';
import '../../external/repositories/device_runtime_repository_impl.dart';
import '../../external/repositories/landing_repository_impl.dart';

class AppDependencies {
  static final GetIt _app = GetIt.asNewInstance();

  static void init() {
    _registerAll(_app);
  }

  /// Registers everything; [Settings] is a singleton, as it holds unsaved values.
  static void _registerAll(GetIt locator) {
    const environment = EnvironmentSettings();
    final dio = Dio();

    dio.interceptors.add(DioFailureHandlingInterceptor(environment));

    locator.registerSingleton(environment);

    locator.registerSingleton(dio);

    locator.registerFactory(
      () => const DeviceRuntimeDatasource(),
    );

    locator.registerFactory<DeviceRuntimeRepository>(
      () => DeviceRuntimeRepositoryImpl(
        locator.get(),
      ),
    );

    locator.registerFactory<LandingRepository>(() {
      final bundledDatasource = LandingDatasource(
        BundledRepositoryFilesDatasource(rootBundle),
      );

      return LandingRepositoryImpl(
        bundledDatasource: bundledDatasource,
        latestDatasource: environment.usesLocalFiles
            ? bundledDatasource
            : LandingDatasource(GithubRepositoryFilesDatasource(dio)),
      );
    });

    locator.registerFactory<SettingsDatasource>(() {
      final preferences = SharedPreferencesAsync();

      return JsonTextSettingsDatasource(
        readText: () => preferences.getString('settings'),
        writeText: (text) => preferences.setString('settings', text),
      );
    });

    locator.registerLazySingleton(
      () => Settings(locator.get(), plugins: const [AppearanceSettings()]),
    );
  }

  static void restart() {
    _app.reset();
  }

  static T get<T extends Object>({
    dynamic param1,
    dynamic param2,
    String? instanceName,
    Type? type,
  }) => _app.get();

  static void registerSingleton<T extends Object>(T instance) {
    _app.registerSingleton(instance);
  }
}
