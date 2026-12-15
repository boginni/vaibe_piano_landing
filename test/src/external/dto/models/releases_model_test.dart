import 'package:flutter_test/flutter_test.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/download_platform_enum.dart';
import 'package:vaibe_piano_landing/src/external/dto/models/releases_model.dart';

void main() {
  test('given releases with phones apart and a platform this page does not '
      'know '
      'when they are read '
      'then the phones come after the computers and the unknown one is left '
      'out', () {
    final releases = ReleasesModel.fromJson({
      'version': '1.1.0',
      'source_code_url': 'https://example.com/code',
      'downloads': [
        {'platform': 'linux', 'url': 'https://example.com/linux'},
        {'platform': 'vision', 'url': 'https://example.com/vision'},
      ],
      'mobile_downloads': [
        {'platform': 'android', 'url': 'https://example.com/android'},
        {'platform': 'ios'},
      ],
    });

    expect(releases.downloads.map((download) => download.platform), [
      DownloadPlatformEnum.linux,
      DownloadPlatformEnum.android,
      DownloadPlatformEnum.ios,
    ]);
    expect(releases.readyDownloadFor(DownloadPlatformEnum.ios), isNull);
    expect(
      releases.readyDownloadFor(DownloadPlatformEnum.android)?.url,
      'https://example.com/android',
    );
  });

  test('given releases from before the phones '
      'when they are read '
      'then they have the computers alone', () {
    final releases = ReleasesModel.fromJson({
      'version': '1.0.0',
      'source_code_url': 'https://example.com/code',
      'downloads': [
        {'platform': 'macos', 'url': 'https://example.com/macos'},
      ],
    });

    expect(releases.downloads.single.platform, DownloadPlatformEnum.macos);
  });
}
