import '../../../domain/dto/entities/landing_feature_entity.dart';
import '../../../domain/dto/entities/landing_icon_enum.dart';

class LandingFeatureModel extends LandingFeatureEntity {
  const LandingFeatureModel({
    required super.icon,
    required super.title,
    required super.description,
  });

  factory LandingFeatureModel.fromJson(Map<String, dynamic> json) {
    return LandingFeatureModel(
      icon: switch (json['icon']) {
        'input' => LandingIconEnum.input,
        'sound' => LandingIconEnum.sound,
        'metronome' => LandingIconEnum.metronome,
        'fingering' => LandingIconEnum.fingering,
        'hot_keys' => LandingIconEnum.hotKeys,
        'audio_output' => LandingIconEnum.audioOutput,
        _ => LandingIconEnum.other,
      },
      title: json['title'],
      description: json['description'],
    );
  }
}
