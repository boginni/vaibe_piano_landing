import 'landing_texts_entity.dart';
import 'releases_entity.dart';

class LandingEntity {
  const LandingEntity({required this.texts, required this.releases});

  final LandingTextsEntity texts;
  final ReleasesEntity releases;
}
