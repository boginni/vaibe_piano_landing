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

  /// Those whose platform this page knows: a later one is left out.
  static List<DownloadModel> listFromJson(List<dynamic>? json) {
    final names = {
      for (final platform in DownloadPlatformEnum.values) platform.name,
    };

    return [
      for (final download in json ?? const [])
        if (names.contains(download['platform']))
          DownloadModel.fromJson(download),
    ];
  }
}
