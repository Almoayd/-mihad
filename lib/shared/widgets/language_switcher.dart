import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../core/localization/app_localizations.dart';
import '../../core/localization/locale_provider.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    final lp = Provider.of<LocaleProvider>(context);
    final current = lp.locale?.languageCode ?? Localizations.localeOf(context).languageCode;

    return PopupMenuButton<String>(
      initialValue: current,
      onSelected: (code) async {
        if (code == 'auto') {
          await lp.clearLocale();
        } else {
          await lp.setLocale(Locale(code));
        }
      },
      itemBuilder: (_) => [
        const PopupMenuItem(value: 'auto', child: Text('Auto')),
        const PopupMenuItem(value: 'en', child: Text('English')),
        const PopupMenuItem(value: 'ar', child: Text('العربية')),
        const PopupMenuItem(value: 'hi', child: Text('हिन्दी')),
      ],
      child: Row(
        children: [
          const Icon(Icons.language, size: 20),
          const SizedBox(width: 8),
          Text(AppLocalizations.of(context).t('language')),
        ],
      ),
    );
  }
}
