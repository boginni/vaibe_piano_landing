import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_showcase_entity.dart';
import '../../app/extensions/context_extensions.dart';
import 'landing_screenshot_widget.dart';

class LandingShowcaseComponent extends StatelessWidget {
  const LandingShowcaseComponent({
    super.key,
    required this.showcase,
    required this.isImageFirst,
    this.sideBySideMinWidth = 900,
  });

  final LandingShowcaseEntity showcase;
  final bool isImageFirst;
  final double sideBySideMinWidth;

  @override
  Widget build(BuildContext context) {
    final textTheme = context.textTheme;
    final image = showcase.image;

    final texts = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      spacing: 16,
      children: [
        Text(
          showcase.title,
          style: textTheme.headlineMedium?.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        Text(
          showcase.description,
          style: textTheme.bodyLarge?.copyWith(
            color: context.colorScheme.onSurfaceVariant,
            height: 1.6,
          ),
        ),
      ],
    );

    if (image == null) {
      return texts;
    }

    final screenshot = LandingScreenshotWidget(image: image);

    if (context.width < sideBySideMinWidth) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        spacing: 32,
        children: [texts, screenshot],
      );
    }

    final isImageLast = !isImageFirst;

    return Row(
      spacing: 64,
      children: [
        if (isImageFirst) Expanded(flex: 3, child: screenshot),
        Expanded(flex: 2, child: texts),
        if (isImageLast) Expanded(flex: 3, child: screenshot),
      ],
    );
  }
}
