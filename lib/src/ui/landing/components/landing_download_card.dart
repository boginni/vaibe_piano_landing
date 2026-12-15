import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/download_entity.dart';
import '../../../domain/dto/entities/download_platform_enum.dart';
import '../../app/extensions/context_extensions.dart';

class LandingDownloadCard extends StatelessWidget {
  const LandingDownloadCard({
    super.key,
    required this.download,
    required this.isVisitorPlatform,
    required this.onDownloadPressed,
  });

  final DownloadEntity download;
  final bool isVisitorPlatform;
  final ValueChanged<String> onDownloadPressed;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final colorScheme = context.colorScheme;
    final platform = download.platform;
    final url = download.url;

    final icon = switch (platform) {
      DownloadPlatformEnum.linux => Icons.terminal,
      DownloadPlatformEnum.windows => Icons.window,
      DownloadPlatformEnum.macos => Icons.laptop_mac,
      DownloadPlatformEnum.web => Icons.public,
      DownloadPlatformEnum.android => Icons.android,
      DownloadPlatformEnum.ios => Icons.phone_iphone,
    };

    final availableLabel = platform == DownloadPlatformEnum.web
        ? l10n.open_in_the_browser
        : l10n.download;

    return Card.outlined(
      margin: EdgeInsets.zero,
      color: isVisitorPlatform ? colorScheme.secondaryContainer : null,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          spacing: 16,
          children: [
            Icon(icon, size: 40, color: colorScheme.primary),
            Text(platform.label, style: context.textTheme.titleLarge),
            FilledButton(
              onPressed: url == null ? null : () => onDownloadPressed(url),
              child: Text(url == null ? l10n.coming_soon : availableLabel),
            ),
          ],
        ),
      ),
    );
  }
}
