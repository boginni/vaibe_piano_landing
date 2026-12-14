import 'dart:convert';

import '../../domain/dto/entities/landing_texts_entity.dart';
import '../../domain/dto/entities/releases_entity.dart';
import '../dto/models/landing_texts_model.dart';
import '../dto/models/releases_model.dart';
import 'repository_files_datasource.dart';

class LandingDatasource {
  const LandingDatasource(this.files);

  final RepositoryFilesDatasource files;

  Future<LandingTextsEntity> getTexts(String languageCode) async {
    final text = await files.readText(
      'github_files/landing/$languageCode.json',
    );

    return LandingTextsModel.fromJson(jsonDecode(text));
  }

  Future<ReleasesEntity> getReleases() async {
    final text = await files.readText('docs/releases.json');

    return ReleasesModel.fromJson(jsonDecode(text));
  }
}
