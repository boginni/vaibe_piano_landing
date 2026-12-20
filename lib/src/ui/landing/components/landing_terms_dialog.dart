import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../../domain/dto/entities/landing_terms_entity.dart';
import '../../app/extensions/context_extensions.dart';

/// A dialog showing [LandingTermsEntity], before a download or from the footer.
///
/// It closes with `true` when [isDownloading] and the terms are accepted.
class LandingTermsDialog extends StatelessWidget {
  const LandingTermsDialog({
    super.key,
    required this.terms,
    required this.isDownloading,
  });

  final LandingTermsEntity terms;

  /// Whether a download waits on [terms], to be accepted rather than read.
  final bool isDownloading;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return AlertDialog(
      title: Text(terms.title),
      scrollable: true,
      content: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 12,
          children: [
            for (final paragraph in terms.paragraphs)
              Text(paragraph, style: context.textTheme.bodyMedium),
          ],
        ),
      ),
      actions: [
        if (isDownloading) ...[
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.cancel),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.accept_and_continue),
          ),
        ] else
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l10n.close),
          ),
      ],
    );
  }
}
