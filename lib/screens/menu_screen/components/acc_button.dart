import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class AccButton extends StatelessWidget {
  final bool showConfirmationDialog;
  final bool islanguageselection;
  final bool isRed;
  final Function() onTap;
  final IconData icon;
  final String text;
  const AccButton({
    super.key,
    this.isRed = false,
    this.islanguageselection = false,
    this.showConfirmationDialog = false,
    required this.onTap,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      pressedOpacity: 0.6,
      padding: EdgeInsets.zero,
      onPressed: onTap,
      child: Column(
        children: [
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Padding(
                padding: const EdgeInsets.only(
                  left: 10,
                  right: 14,
                ),
                child: Row(
                  children: [
                    Icon(
                      icon,
                      color: isRed
                          ? CupertinoColors.systemRed
                          : Theme.of(context).colorScheme.secondary,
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
                          color: isRed
                              ? CupertinoColors.systemRed
                              : Theme.of(context).colorScheme.secondary,
                          fontSize: 18,
                          fontFamily: "logofont",
                        ),
                        child: Text(
                          text,
                        )),
                    if (islanguageselection)
                      Row(
                        children: [
                          TextButton(
                            style: ButtonStyle(
                              splashFactory: NoSplash.splashFactory,
                              foregroundColor: MaterialStateProperty.all(
                                context.locale.languageCode == "tr"
                                    ? AppColors.primarycolor1
                                    : Theme.of(context).colorScheme.secondary,
                              ),
                            ),
                            onPressed: onTap(),
                            child: const Text("TR"),
                          ),
                          const Text("/"),
                          TextButton(
                            style: ButtonStyle(
                              splashFactory: NoSplash.splashFactory,
                              foregroundColor: MaterialStateProperty.all(
                                context.locale.languageCode == "en"
                                    ? AppColors.primarycolor1
                                    : Theme.of(context).colorScheme.secondary,
                              ),
                            ),
                            onPressed: onTap(),
                            child: const Text("EN"),
                          ),
                        ],
                      ),
                    SizedBox(
                      width: 45,
                      child: Icon(
                        Icons.arrow_forward_ios_rounded,
                        size: 18,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(
              right: 8,
              left: 50,
              top: 10,
            ),
            child: Divider(
              height: 0.1,
              thickness: 0.4,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
