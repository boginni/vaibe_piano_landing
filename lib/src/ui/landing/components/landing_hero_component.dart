import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/download_entity.dart';
import '../../../domain/dto/entities/landing_image_enum.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_screenshot_widget.dart';

class LandingHeroComponent extends StatelessWidget {
  const LandingHeroComponent({
    super.key,
    required this.title,
    required this.subtitle,
    required this.readyDownload,
    required this.onDownloadsPressed,
    required this.onDownloadPressed,
    required this.onSourceCodePressed,
    this.largeTitleMinWidth = 720,
  });

  final String title;
  final String subtitle;

  /// The [DownloadEntity] for the visitor's device, null until it has a file.
  final DownloadEntity? readyDownload;
  final VoidCallback onDownloadsPressed;
  final ValueChanged<String> onDownloadPressed;
  final VoidCallback onSourceCodePressed;
  final double largeTitleMinWidth;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final textTheme = context.textTheme;
    final hasLargeTitle = context.width >= largeTitleMinWidth;

    return Column(
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style:
              (hasLargeTitle
                      ? textTheme.displayMedium
                      : textTheme.headlineLarge)
                  ?.copyWith(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 16),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 720),
          child: Text(
            subtitle,
            textAlign: TextAlign.center,
            style: textTheme.titleMedium?.copyWith(
              color: context.colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ),
        const SizedBox(height: 32),
        Wrap(
          alignment: WrapAlignment.center,
          spacing: 16,
          runSpacing: 16,
          children: [
            switch (readyDownload) {
              DownloadEntity(:final platform, :final url?) => FilledButton.icon(
                onPressed: () => onDownloadPressed(url),
                icon: const Icon(Icons.download),
                label: Text(l10n.download_for_x(platform.label)),
              ),
              _ => FilledButton.icon(
                onPressed: onDownloadsPressed,
                icon: const Icon(Icons.arrow_downward),
                label: Text(l10n.see_the_downloads),
              ),
            },
            OutlinedButton.icon(
              onPressed: onSourceCodePressed,
              icon: const Icon(Icons.code),
              label: Text(l10n.see_the_code),
            ),
          ],
        ),
        const SizedBox(height: 56),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1000),
          child: const LandingScreenshotWidget(
            image: LandingImageEnum.sheetAndFalling,
          ),
        ),
      ],
    );
  }
}
