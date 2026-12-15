import 'package:app_l10n/app_l10n.dart';
import 'package:error_handler_with_result/error_handler_with_result.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart' hide TestFailure;
import 'package:mocktail/mocktail.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/download_platform_enum.dart';
import 'package:vaibe_piano_landing/src/ui/landing/controllers/landing_controller.dart';
import 'package:vaibe_piano_landing/src/ui/landing/controllers/landing_store.dart';
import 'package:vaibe_piano_landing/src/ui/landing/pages/landing_page.dart';

import '../../../fakes/fake_repositories.dart';
import '../../../fixtures/landing_fixture.dart';

void main() {
  late MockDeviceRuntimeRepository runtimeRepository;

  Future<void> pumpPage(
    WidgetTester tester, {
    String? linuxUrl,
    Size size = const Size(1280, 900),
  }) async {
    final repository = MockLandingRepository();
    final landing = Result.success(landingFixture(linuxUrl: linuxUrl));
    runtimeRepository = MockDeviceRuntimeRepository();
    when(
      () => repository.getBundledLanding(any()),
    ).thenAnswer((_) async => landing);
    when(
      () => repository.getLatestLanding(any()),
    ).thenAnswer((_) async => landing);
    when(() => runtimeRepository.getVisitorPlatform()).thenAnswer(
      (_) async => const Result.success(DownloadPlatformEnum.linux),
    );
    when(
      () => runtimeRepository.openUrl(any()),
    ).thenAnswer((_) async => const Result.success());

    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        home: LandingPage(
          controller: LandingController(
            repository,
            runtimeRepository,
            Settings(
              InMemorySettingsDatasource(),
              plugins: const [AppearanceSettings()],
            ),
            store: LandingStore(),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('given a version ready for the visitor '
      'when the main button is pressed and the terms accepted '
      'then it opens that download', (tester) async {
    await pumpPage(tester, linuxUrl: 'https://example.com/linux.tar.gz');

    await tester.tap(find.text('Download for Linux'));
    await tester.pumpAndSettle();

    expect(find.text('Use it as it is.'), findsOneWidget);
    verifyNever(() => runtimeRepository.openUrl(any()));

    await tester.tap(find.text('Accept and continue'));
    await tester.pumpAndSettle();

    verify(
      () => runtimeRepository.openUrl('https://example.com/linux.tar.gz'),
    ).called(1);
  });

  testWidgets('given a version ready for the visitor '
      'when the main button is pressed and the terms cancelled '
      'then nothing is downloaded', (tester) async {
    await pumpPage(tester, linuxUrl: 'https://example.com/linux.tar.gz');

    await tester.tap(find.text('Download for Linux'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();

    expect(find.text('Use it as it is.'), findsNothing);
    verifyNever(() => runtimeRepository.openUrl(any()));
  });

  testWidgets('given nothing to download yet '
      'when the main button is pressed '
      'then it goes to the downloads, all coming soon', (tester) async {
    await pumpPage(tester);

    await tester.tap(find.text('See the downloads'));
    await tester.pumpAndSettle();

    expect(find.text('Coming soon').hitTestable(), findsNWidgets(2));
    verifyNever(() => runtimeRepository.openUrl(any()));
  });

  testWidgets('given a phone '
      'when the page opens '
      'then everything fits its width', (tester) async {
    await pumpPage(tester, size: const Size(360, 740));

    expect(tester.takeException(), isNull);
    expect(find.text('Hero'), findsOneWidget);
  });
}
