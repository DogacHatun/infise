import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/constants/theme/theme_provider.dart';

class LanguageAccButton extends ConsumerWidget {
  final String text;
  final bool isDarkMode;
  final IconData icon;
  final Function()? onEnSelected;
  final Function()? onTrSelected;
  final Function(bool value)? onThemeChanged;

  const LanguageAccButton({
    required this.isDarkMode,
    required this.icon,
    required this.text,
    this.onEnSelected,
    this.onTrSelected,
    this.onThemeChanged,
    super.key,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final themeProvider = ref.watch(appThemeStateNotifier);
    return GestureDetector(
      child: Column(
        children: [
          const SizedBox(
            height: 7,
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 10,
                ),
                child: Row(
                  children: [
                    Icon(
                      icon,
                      color: Theme.of(context).colorScheme.secondary,
                      size: 25,
                    ),
                  ],
                ),
              ),
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DefaultTextStyle(
                        style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontSize: 18,
                          fontFamily: "logofont",
                        ),
                        child: Text(
                          text,
                        )),
                    if (!isDarkMode)
                      Row(
                        children: [
                          CupertinoButton(
                            pressedOpacity: 1,
                            padding: EdgeInsets.zero,
                            onPressed: () => onTrSelected!(),
                            child: Text(
                              "TR",
                              style: TextStyle(
                                  color: context.locale.languageCode == "tr"
                                      ? AppColors.primarycolor1
                                      : Theme.of(context).colorScheme.secondary,
                                  fontFamily: "logofont",
                                  fontSize: 15),
                            ),
                          ),
                          Text(
                            "/",
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontFamily: "logofont",
                                fontSize: 15),
                          ),
                          CupertinoButton(
                            pressedOpacity: 1,
                            padding: EdgeInsets.zero,
                            onPressed: () => onEnSelected!(),
                            child: Text(
                              "EN",
                              style: TextStyle(
                                  color: context.locale.languageCode == "en"
                                      ? AppColors.primarycolor1
                                      : Theme.of(context).colorScheme.secondary,
                                  fontFamily: "logofont",
                                  fontSize: 15),
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
              if (isDarkMode)
                Transform.scale(
                  scale: 0.8,
                  child: CupertinoSwitch(
                    value: themeProvider.isDark,
                    onChanged: (value) => onThemeChanged!(value),
                    activeColor: AppColors.primarycolor1,
                  ),
                )
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              right: 8,
              left: 50,
              top: 5,
            ),
            child: Divider(
              height: 0.1,
              thickness: 0.8,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }
}

String getCurrentLanguage(BuildContext context) {
  Locale currentLocale = Localizations.localeOf(context);
  String currentLanguage = Intl.shortLocale(currentLocale.toString());

  switch (currentLanguage) {
    case 'en':
      return 'En';
    case 'tr':
      return 'Tr';
    default:
      return 'Unknown';
  }
}

String getCurrentLanguageName(String languageCode) {
  switch (languageCode) {
    case 'en':
      return 'En';
    case 'tr':
      return 'Tr';
    default:
      return 'Unknown';
  }
}
