import '../../../domain/dto/entities/landing_image_enum.dart';
import '../../../domain/dto/entities/landing_showcase_entity.dart';

class LandingShowcaseModel extends LandingShowcaseEntity {
  const LandingShowcaseModel({
    required super.image,
    required super.title,
    required super.description,
  });

  factory LandingShowcaseModel.fromJson(Map<String, dynamic> json) {
    return LandingShowcaseModel(
      image: LandingImageEnum.values.asNameMap()[json['image']],
      title: json['title'],
      description: json['description'],
    );
  }
}
