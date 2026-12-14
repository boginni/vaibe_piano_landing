import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class LandingFooterComponent extends StatelessWidget {
  const LandingFooterComponent({
    super.key,
    required this.text,
    required this.onSourceCodePressed,
  });

  final String text;
  final VoidCallback onSourceCodePressed;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 16,
      children: [
        Text(text, style: context.textTheme.bodyMedium),
        TextButton(
          onPressed: onSourceCodePressed,
          child: Text(context.l10n.see_the_code),
        ),
      ],
    );
  }
}
