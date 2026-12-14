import 'landing_image_enum.dart';

class LandingShowcaseEntity {
  const LandingShowcaseEntity({
    required this.image,
    required this.title,
    required this.description,
  });

  /// Null for an image this version of the page doesn't have.
  final LandingImageEnum? image;
  final String title;
  final String description;
}
