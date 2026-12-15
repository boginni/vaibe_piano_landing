import '../../../domain/dto/entities/releases_entity.dart';
import 'download_model.dart';

class ReleasesModel extends ReleasesEntity {
  const ReleasesModel({
    required super.version,
    required super.sourceCodeUrl,
    required super.downloads,
  });

  factory ReleasesModel.fromJson(Map<String, dynamic> json) {
    return ReleasesModel(
      version: json['version'],
      sourceCodeUrl: json['source_code_url'],
      downloads: [
        ...DownloadModel.listFromJson(json['downloads']),
        ...DownloadModel.listFromJson(json['mobile_downloads']),
      ],
    );
  }
}
