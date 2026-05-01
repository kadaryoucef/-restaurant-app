import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class LanguageSwitcher extends StatelessWidget {
  const LanguageSwitcher({super.key});

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<Locale>(
      icon: const Icon(Icons.language, color: AppColors.primary),
      onSelected: (Locale locale) {
        context.setLocale(locale);
      },
      itemBuilder: (BuildContext context) => <PopupMenuEntry<Locale>>[
        const PopupMenuItem<Locale>(
          value: Locale('ar'),
          child: Text('العربية'),
        ),
        const PopupMenuItem<Locale>(
          value: Locale('fr'),
          child: Text('Français'),
        ),
        const PopupMenuItem<Locale>(
          value: Locale('en'),
          child: Text('English'),
        ),
      ],
    );
  }
}
