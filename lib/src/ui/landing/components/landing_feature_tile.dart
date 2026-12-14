import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_feature_entity.dart';
import '../../../domain/dto/entities/landing_icon_enum.dart';
import '../../app/extensions/context_extensions.dart';

class LandingFeatureTile extends StatelessWidget {
  const LandingFeatureTile({super.key, required this.feature});

  final LandingFeatureEntity feature;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    final icon = switch (feature.icon) {
      LandingIconEnum.input => Icons.piano,
      LandingIconEnum.sound => Icons.graphic_eq,
      LandingIconEnum.metronome => Icons.av_timer,
      LandingIconEnum.fingering => Icons.back_hand_outlined,
      LandingIconEnum.hotKeys => Icons.bolt,
      LandingIconEnum.audioOutput => Icons.speaker_outlined,
      LandingIconEnum.other => Icons.music_note,
    };

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Icon(icon, size: 32, color: colorScheme.primary),
          Text(feature.title, style: context.textTheme.titleLarge),
          Text(
            feature.description,
            style: context.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }
}
