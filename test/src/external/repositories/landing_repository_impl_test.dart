import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/download_platform_enum.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_icon_enum.dart';
import 'package:vaibe_piano_landing/src/external/datasources/landing_datasource.dart';
import 'package:vaibe_piano_landing/src/external/datasources/repository_files_datasource.dart';
import 'package:vaibe_piano_landing/src/external/repositories/landing_repository_impl.dart';

class MockRepositoryFilesDatasource extends Mock
    implements RepositoryFilesDatasource {}

void main() {
  const textsJson = '''
{
  "hero": {"title": "Title", "subtitle": "Subtitle"},
  "showcases": [
    {"image": "not_in_this_build", "title": "A", "description": "B"}
  ],
  "features": {
    "title": "Features",
    "items": [
      {"icon": "hot_keys", "title": "C", "description": "D"},
      {"icon": "not_in_this_build", "title": "E", "description": "F"}
    ]
  },
  "downloads": {"title": "G", "description": "H"},
  "footer": "I",
  "terms": {"title": "J", "paragraphs": ["K", "L"]}
}
''';
  const releasesJson = '''
{
  "version": "2.0.0",
  "source_code_url": "https://example.com",
  "downloads": [
    {"platform": "linux", "url": "https://example.com/linux.tar.gz"},
    {"platform": "macos", "url": null}
  ]
}
''';

  late MockRepositoryFilesDatasource bundledFiles;
  late MockRepositoryFilesDatasource latestFiles;
  late LandingRepositoryImpl repository;

  setUp(() {
    bundledFiles = MockRepositoryFilesDatasource();
    latestFiles = MockRepositoryFilesDatasource();
    repository = LandingRepositoryImpl(
      bundledDatasource: LandingDatasource(bundledFiles),
      latestDatasource: LandingDatasource(latestFiles),
    );
  });

  test('given the files on GitHub '
      'when the latest landing is asked for '
      'then it has their texts and releases, whatever icons and images '
      'this build lacks', () async {
    when(
      () => latestFiles.readText('github_files/landing/hi.json'),
    ).thenAnswer((_) async => textsJson);
    when(
      () => latestFiles.readText('docs/releases.json'),
    ).thenAnswer((_) async => releasesJson);

    final result = await repository.getLatestLanding('hi');

    final landing = result.success;
    expect(landing.texts.heroTitle, 'Title');
    expect(landing.texts.terms!.paragraphs, ['K', 'L']);
    expect(landing.texts.showcases.single.image, isNull);
    expect(landing.texts.features.map((feature) => feature.icon), [
      LandingIconEnum.hotKeys,
      LandingIconEnum.other,
    ]);
    expect(
      landing.releases.readyDownloadFor(DownloadPlatformEnum.linux)?.url,
      'https://example.com/linux.tar.gz',
    );
    expect(
      landing.releases.readyDownloadFor(DownloadPlatformEnum.macos),
      isNull,
    );
    verifyNever(() => bundledFiles.readText(any()));
  });

  test('given texts from before the terms, as a browser may have cached '
      'when the latest landing is asked for '
      'then it loads, with no terms', () async {
    when(
      () => latestFiles.readText('github_files/landing/hi.json'),
    ).thenAnswer(
      (_) async => textsJson.replaceFirst(
        ',\n  "terms": {"title": "J", "paragraphs": ["K", "L"]}',
        '',
      ),
    );
    when(
      () => latestFiles.readText('docs/releases.json'),
    ).thenAnswer((_) async => releasesJson);

    final result = await repository.getLatestLanding('hi');

    expect(result.success.texts.terms, isNull);
  });

  test('given GitHub out of reach '
      'when the latest landing is asked for '
      'then it is a failure', () async {
    when(() => latestFiles.readText(any())).thenThrow(Exception('offline'));

    final result = await repository.getLatestLanding('en');

    expect(result.isFailure, isTrue);
  });
}
