import 'package:app_assets/app_assets.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_image_enum.dart';
import '../../app/extensions/context_extensions.dart';

class LandingScreenshotWidget extends StatelessWidget {
  const LandingScreenshotWidget({super.key, required this.image});

  final LandingImageEnum image;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;
    final isDarkMode = context.isDarkMode;

    final asset = switch (image) {
      LandingImageEnum.sheet =>
        isDarkMode
            ? AppAssetsScreenshots.sheetDarkWebp
            : AppAssetsScreenshots.sheetLightWebp,
      LandingImageEnum.sheetAndFalling =>
        isDarkMode
            ? AppAssetsScreenshots.sheetAndFallingDarkWebp
            : AppAssetsScreenshots.sheetAndFallingLightWebp,
      LandingImageEnum.practice =>
        isDarkMode
            ? AppAssetsScreenshots.practiceDarkWebp
            : AppAssetsScreenshots.practiceLightWebp,
      LandingImageEnum.levels =>
        isDarkMode
            ? AppAssetsScreenshots.levelsDarkWebp
            : AppAssetsScreenshots.levelsLightWebp,
      LandingImageEnum.falling =>
        isDarkMode
            ? AppAssetsScreenshots.fallingDarkWebp
            : AppAssetsScreenshots.fallingLightWebp,
    };

    return AspectRatio(
      aspectRatio: 16 / 10,
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: colorScheme.outlineVariant),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(16),
          child: Image.asset(
            asset,
            fit: BoxFit.cover,
            filterQuality: FilterQuality.medium,
            excludeFromSemantics: true,
          ),
        ),
      ),
    );
  }
}
