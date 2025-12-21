import 'package:animated_custom_dropdown/custom_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/settings_provider.dart';
import '../../l10n/app_localizations.dart';

class Settings extends StatelessWidget {
  const Settings({super.key});

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<SettingsProvider>(context);

    var theme = Theme.of(context);
    var lang = AppLocalizations.of(context)!;
    List<String> _lang = ["English", "عربي"];
    List<String> _theme = ["light", "Dark"];

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 46),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(lang.language, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 16),
          CustomDropdown<String>(
            hintText: 'Select job role',
            items: _lang,
            initialItem: provider.currentLanguage == "en" ? _lang[0] : _lang[1],
            onChanged: (value) {
              if (value == "English") {
                provider.changeCurrentLanguage("en");
              }
              if (value == "عربي") {
                provider.changeCurrentLanguage("ar");
              }
            },
          ),
          const SizedBox(height: 16),

          Text(lang.thememode, style: theme.textTheme.bodyMedium),
          const SizedBox(height: 16),
          CustomDropdown<String>(
            hintText: 'Select job role',
            items: _theme,
            initialItem: _theme[0],
            onChanged: (value) {
              if (value == "light") {
                provider.changeCurrentThemeMode(ThemeMode.light);
              }
              if (value == "Dark") {
                provider.changeCurrentThemeMode(ThemeMode.dark);
              }
            },
          ),
        ],
      ),
    );
  }
}
