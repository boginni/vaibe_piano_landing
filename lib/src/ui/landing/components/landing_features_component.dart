import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_feature_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_grid_widget.dart';
import 'landing_feature_tile.dart';

class LandingFeaturesComponent extends StatelessWidget {
  const LandingFeaturesComponent({
    super.key,
    required this.title,
    required this.features,
  });

  final String title;
  final List<LandingFeatureEntity> features;

  @override
  Widget build(BuildContext context) {
    return Column(
      spacing: 40,
      children: [
        Text(
          title,
          textAlign: TextAlign.center,
          style: context.textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        LandingGridWidget(
          children: [
            for (final feature in features)
              LandingFeatureTile(feature: feature),
          ],
        ),
      ],
    );
  }
}
