import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class ExceptionDialog extends StatelessWidget {
  final String title;
  final bool colorOption;
  final String errorText;
  final Function? ontap;
  final String? buttonText;
  const ExceptionDialog(
      {super.key,
      required this.title,
      required this.errorText,
      this.ontap,
      this.buttonText,
      this.colorOption = false});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: !colorOption
          ? Theme.of(context).colorScheme.background
          : Theme.of(context).colorScheme.primary,
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.primarycolor1,
          fontFamily: "logofont",
        ),
      ),
      content: Text(
        errorText,
        style: const TextStyle(
          color: Colors.white,
          fontFamily: "logofont",
        ),
      ),
      actions: [
        CupertinoButton(
          padding: const EdgeInsets.all(5),
          onPressed: () {
            if (ontap != null) {
              Navigator.of(context).pop();
              ontap!();
            } else {
              Navigator.of(context).pop();
            }
          },
          child: Text(
            buttonText ?? "Tamam",
            style: const TextStyle(
              color: AppColors.primarycolor1,
              fontFamily: "logofont",
            ),
          ),
        ),
      ],
    );
  }
}
