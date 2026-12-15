import '../../../domain/dto/entities/landing_terms_entity.dart';

class LandingTermsModel extends LandingTermsEntity {
  const LandingTermsModel({required super.title, required super.paragraphs});

  factory LandingTermsModel.fromJson(Map<String, dynamic> json) {
    return LandingTermsModel(
      title: json['title'],
      paragraphs: [
        for (final paragraph in json['paragraphs'] as List) '$paragraph',
      ],
    );
  }
}
