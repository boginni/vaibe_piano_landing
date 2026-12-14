import 'package:app_l10n/app_l10n.dart';
import 'package:flutter/material.dart';

import '../../app/extensions/context_extensions.dart';

class LandingLanguageMenu extends StatelessWidget {
  const LandingLanguageMenu({super.key, required this.onLanguageChanged});

  final ValueChanged<String> onLanguageChanged;

  @override
  Widget build(BuildContext context) {
    final currentLanguageCode = context.locale.languageCode;

    return MenuAnchor(
      menuChildren: [
        for (final locale in AppLocalizations.supportedLocales)
          MenuItemButton(
            leadingIcon: Icon(
              locale.languageCode == currentLanguageCode ? Icons.check : null,
            ),
            onPressed: () => onLanguageChanged(locale.languageCode),
            child: Text(lookupAppLocalizations(locale).locale_name),
          ),
      ],
      builder: (context, menuController, child) {
        return IconButton(
          tooltip: context.l10n.language,
          icon: const Icon(Icons.translate),
          onPressed: () => menuController.isOpen
              ? menuController.close()
              : menuController.open(),
        );
      },
    );
  }
}
