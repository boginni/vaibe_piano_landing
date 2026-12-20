import 'package:feature_settings/feature_settings.dart';

import '../../../domain/repositories/device_runtime_repository.dart';
import '../../../domain/repositories/landing_repository.dart';
import 'landing_store.dart';

class LandingController {
  const LandingController(
    this.landingRepository,
    this.runtimeRepository,
    this.settings, {
    required this.store,
  });

  final LandingRepository landingRepository;
  final DeviceRuntimeRepository runtimeRepository;
  final Settings settings;
  final LandingStore store;

  Future<void> init(String languageCode) async {
    store.state = LandingStoreState.loading();
    await loadLanding(languageCode);
  }

  Future<void> changeLanguage(String languageCode) async {
    settings.set(AppearanceSettings.language, languageCode);
    await loadLanding(languageCode);
  }

  void changeThemeMode(ThemeModeEnum themeMode) {
    settings.set(AppearanceSettings.themeMode, themeMode);
  }

  /// Shows [LandingRepository.getBundledLanding] at once, then [LandingRepository.getLatestLanding].
  Future<void> loadLanding(String languageCode) async {
    store.requestedLanguageCode = languageCode;

    final platformResult = await runtimeRepository.getVisitorPlatform();

    final visitorPlatform = platformResult.isSuccess
        ? platformResult.success
        : null;

    final bundledResult = await landingRepository.getBundledLanding(
      languageCode,
    );

    if (store.requestedLanguageCode != languageCode) {
      return;
    }

    if (bundledResult.isFailure) {
      store.state = LandingStoreState.failure(bundledResult.failure);
      bundledResult.failure.throwError();
    }

    store.state = LandingStoreState.success(
      bundledResult.success,
      visitorPlatform: visitorPlatform,
    );

    final latestResult = await landingRepository.getLatestLanding(languageCode);

    if (latestResult.isFailure) {
      latestResult.failure.throwError();
    }

    if (store.requestedLanguageCode != languageCode) {
      return;
    }

    store.state = LandingStoreState.success(
      latestResult.success,
      visitorPlatform: visitorPlatform,
    );
  }

  Future<void> openUrl(String url) async {
    final result = await runtimeRepository.openUrl(url);

    if (result.isFailure) {
      result.failure.throwError();
    }
  }
}
