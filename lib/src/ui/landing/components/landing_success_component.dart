import 'package:flutter/material.dart';

import '../../../domain/dto/entities/download_platform_enum.dart';
import '../../../domain/dto/entities/landing_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_downloads_component.dart';
import 'landing_features_component.dart';
import 'landing_footer_component.dart';
import 'landing_hero_component.dart';
import 'landing_section_widget.dart';
import 'landing_showcase_component.dart';

class LandingSuccessComponent extends StatelessWidget {
  const LandingSuccessComponent({
    super.key,
    required this.landing,
    required this.visitorPlatform,
    required this.scrollController,
    required this.featuresKey,
    required this.downloadsKey,
    required this.onDownloadsPressed,
    required this.onDownloadPressed,
    required this.onTermsPressed,
    required this.onUrlPressed,
  });

  final LandingEntity landing;
  final DownloadPlatformEnum? visitorPlatform;
  final ScrollController scrollController;
  final GlobalKey featuresKey;
  final GlobalKey downloadsKey;
  final VoidCallback onDownloadsPressed;

  /// The action for a download's URL; unlike [onUrlPressed], terms come first.
  final ValueChanged<String> onDownloadPressed;
  final VoidCallback? onTermsPressed;
  final ValueChanged<String> onUrlPressed;

  @override
  Widget build(BuildContext context) {
    final texts = landing.texts;
    final releases = landing.releases;
    final alternateColor = context.colorScheme.surfaceContainerLow;

    return SelectionArea(
      child: SingleChildScrollView(
        controller: scrollController,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            LandingSectionWidget(
              child: LandingHeroComponent(
                title: texts.heroTitle,
                subtitle: texts.heroSubtitle,
                readyDownload: releases.readyDownloadFor(visitorPlatform),
                onDownloadsPressed: onDownloadsPressed,
                onDownloadPressed: onDownloadPressed,
                onSourceCodePressed: () => onUrlPressed(releases.sourceCodeUrl),
              ),
            ),

            for (var i = 0; i < texts.showcases.length; i++)
              LandingSectionWidget(
                color: i.isEven ? alternateColor : null,
                child: LandingShowcaseComponent(
                  showcase: texts.showcases[i],
                  isImageFirst: i.isEven,
                ),
              ),

            LandingSectionWidget(
              key: featuresKey,
              color: texts.showcases.length.isEven ? alternateColor : null,
              child: LandingFeaturesComponent(
                title: texts.featuresTitle,
                features: texts.features,
              ),
            ),
            LandingSectionWidget(
              key: downloadsKey,
              child: LandingDownloadsComponent(
                title: texts.downloadsTitle,
                description: texts.downloadsDescription,
                releases: releases,
                visitorPlatform: visitorPlatform,
                onDownloadPressed: onDownloadPressed,
              ),
            ),
            LandingSectionWidget(
              color: alternateColor,
              verticalPadding: 24,
              child: LandingFooterComponent(
                text: texts.footer,
                onSourceCodePressed: () => onUrlPressed(releases.sourceCodeUrl),
                onTermsPressed: onTermsPressed,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
