import 'package:vaibe_piano_landing/src/domain/dto/entities/download_entity.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/download_platform_enum.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_entity.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_feature_entity.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_icon_enum.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_image_enum.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_showcase_entity.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_terms_entity.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/landing_texts_entity.dart';
import 'package:vaibe_piano_landing/src/domain/dto/entities/releases_entity.dart';

LandingEntity landingFixture({String heroTitle = 'Hero', String? linuxUrl}) {
  return LandingEntity(
    texts: LandingTextsEntity(
      heroTitle: heroTitle,
      heroSubtitle: 'Subtitle',
      showcases: const [
        LandingShowcaseEntity(
          image: LandingImageEnum.sheet,
          title: 'Showcase',
          description: 'Showcase description',
        ),
      ],
      featuresTitle: 'All features',
      features: const [
        LandingFeatureEntity(
          icon: LandingIconEnum.input,
          title: 'Feature',
          description: 'Feature description',
        ),
      ],
      downloadsTitle: 'Downloads',
      downloadsDescription: 'Downloads description',
      footer: 'Footer',
      terms: const LandingTermsEntity(
        title: 'Terms',
        paragraphs: ['Use it as it is.'],
      ),
    ),
    releases: ReleasesEntity(
      version: '1.0.0',
      sourceCodeUrl: 'https://example.com/code',
      downloads: [
        DownloadEntity(platform: DownloadPlatformEnum.linux, url: linuxUrl),
        const DownloadEntity(platform: DownloadPlatformEnum.windows),
      ],
    ),
  );
}
