import 'download_entity.dart';
import 'download_platform_enum.dart';

class ReleasesEntity {
  const ReleasesEntity({
    required this.version,
    required this.sourceCodeUrl,
    required this.downloads,
  });

  final String version;
  final String sourceCodeUrl;
  final List<DownloadEntity> downloads;

  DownloadEntity? readyDownloadFor(DownloadPlatformEnum? platform) {
    return downloads
        .where(
          (download) => download.platform == platform && download.url != null,
        )
        .firstOrNull;
  }
}
