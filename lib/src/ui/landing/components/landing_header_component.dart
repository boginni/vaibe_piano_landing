import 'package:app_assets/app_assets.dart';
import 'package:app_l10n/app_l10n.dart';
import 'package:feature_settings/feature_settings.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';
import 'landing_language_menu.dart';

class LandingHeaderComponent extends StatelessWidget
    implements PreferredSizeWidget {
  const LandingHeaderComponent({
    super.key,
    required this.onFeaturesPressed,
    required this.onDownloadsPressed,
    required this.onLanguageChanged,
    required this.onThemeModeChanged,
    this.sectionLinksMinWidth = 720,
  });

  final VoidCallback onFeaturesPressed;
  final VoidCallback onDownloadsPressed;
  final ValueChanged<String> onLanguageChanged;
  final ValueChanged<ThemeModeEnum> onThemeModeChanged;
  final double sectionLinksMinWidth;

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isDarkMode = context.isDarkMode;
    final hasSectionLinks = context.width >= sectionLinksMinWidth;

    return AppBar(
      title: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 12,
        children: [
          Image.asset(AppAssetsImages.vaibePianoIconPng, width: 32, height: 32),
          Flexible(child: Text(l10n.vaibe_piano)),
        ],
      ),
      actionsPadding: const EdgeInsets.only(right: 12),
      actions: [
        if (hasSectionLinks) ...[
          TextButton(
            onPressed: onFeaturesPressed,
            child: Text(l10n.features),
          ),
          TextButton(
            onPressed: onDownloadsPressed,
            child: Text(l10n.download),
          ),
        ],
        LandingLanguageMenu(onLanguageChanged: onLanguageChanged),
        IconButton(
          tooltip: isDarkMode
              ? l10n.switch_to_the_light_theme
              : l10n.switch_to_the_dark_theme,
          icon: Icon(
            isDarkMode ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          ),
          onPressed: () => onThemeModeChanged(
            isDarkMode ? ThemeModeEnum.light : ThemeModeEnum.dark,
          ),
        ),
      ],
    );
  }
}
