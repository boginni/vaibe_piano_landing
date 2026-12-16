import 'landing_feature_entity.dart';
import 'landing_showcase_entity.dart';
import 'landing_terms_entity.dart';

class LandingTextsEntity {
  const LandingTextsEntity({
    required this.heroTitle,
    required this.heroSubtitle,
    required this.showcases,
    required this.featuresTitle,
    required this.features,
    required this.downloadsTitle,
    required this.downloadsDescription,
    required this.footer,
    this.terms,
  });

  final String heroTitle;
  final String heroSubtitle;
  final List<LandingShowcaseEntity> showcases;
  final String featuresTitle;
  final List<LandingFeatureEntity> features;
  final String downloadsTitle;
  final String downloadsDescription;
  final String footer;

  /// Accepted before every download. None in texts from before them, which a
  /// browser may still have cached: then downloads start at once.
  final LandingTermsEntity? terms;
}
