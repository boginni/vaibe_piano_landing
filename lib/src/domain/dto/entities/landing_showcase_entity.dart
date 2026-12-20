import 'landing_image_enum.dart';

class LandingShowcaseEntity {
  const LandingShowcaseEntity({
    required this.image,
    required this.title,
    required this.description,
  });

  /// The screenshot, null for one [LandingImageEnum] doesn't list yet.
  final LandingImageEnum? image;
  final String title;
  final String description;
}
