import '../../../domain/dto/entities/download_entity.dart';
import '../../../domain/dto/entities/download_platform_enum.dart';

class DownloadModel extends DownloadEntity {
  const DownloadModel({required super.platform, super.url});

  factory DownloadModel.fromJson(Map<String, dynamic> json) {
    return DownloadModel(
      platform: DownloadPlatformEnum.values.byName(json['platform']),
      url: json['url'],
    );
  }

  /// Reads the downloads whose [DownloadPlatformEnum] this page knows, skipping later ones.
  static List<DownloadModel> listFromJson(List<dynamic>? json) {
    final knownPlatformNames = {
      for (final platform in DownloadPlatformEnum.values) platform.name,
    };

    final downloadsJson = json ?? const [];
    final knownDownloadsJson = downloadsJson.where(
      (download) => knownPlatformNames.contains(download['platform']),
    );

    return [
      for (final download in knownDownloadsJson)
        DownloadModel.fromJson(download),
    ];
  }
}
