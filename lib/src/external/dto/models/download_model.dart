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
}
