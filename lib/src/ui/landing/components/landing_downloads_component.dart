import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/download_platform_enum.dart';
import '../../../domain/dto/entities/releases_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_grid_widget.dart';
import 'landing_download_card.dart';

class LandingDownloadsComponent extends StatelessWidget {
  const LandingDownloadsComponent({
    super.key,
    required this.title,
    required this.description,
    required this.releases,
    required this.visitorPlatform,
    required this.onDownloadPressed,
  });

  final String title;
  final String description;
  final ReleasesEntity releases;
  final DownloadPlatformEnum? visitorPlatform;
  final ValueChanged<String> onDownloadPressed;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;

    final mutedStyle = textTheme.bodyLarge?.copyWith(
      color: context.colorScheme.onSurfaceVariant,
    );

    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 12),
        Text(description, textAlign: TextAlign.center, style: mutedStyle),
        Text(
          context.l10n.version_x(releases.version),
          textAlign: TextAlign.center,
          style: mutedStyle,
        ),
        const SizedBox(height: 40),
        LandingGridWidget(
          children: [
            for (final download in releases.downloads)
              LandingDownloadCard(
                download: download,
                isVisitorPlatform: download.platform == visitorPlatform,
                onDownloadPressed: onDownloadPressed,
              ),
          ],
        ),
      ],
    );
  }
}
