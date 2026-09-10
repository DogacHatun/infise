import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class SelectButton extends StatelessWidget {
  final String text;
  final IconData icon;
  final bool isSelected;
  final Function()? ontap;
  final bool istemplate;
  final bool isExpiry;
  final String? iconText;

  const SelectButton(
      {required this.isSelected,
      required this.ontap,
      required this.text,
      required this.icon,
      this.istemplate = false,
      super.key,
      this.isExpiry = false,
      this.iconText});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: istemplate ? 110 : 170,
      width: istemplate ? 110 : 185,
      child: ElevatedButton(
        onPressed: ontap,
        style: ElevatedButton.styleFrom(
          side: BorderSide(
            color: isSelected
                ? AppColors.primarycolor1
                : Theme.of(context).colorScheme.primary,
            width: 2.0,
          ),
          splashFactory: NoSplash.splashFactory,
          backgroundColor: Theme.of(context).colorScheme.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10.0),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (isExpiry)
              Text(
                iconText.toString(),
                style: TextStyle(
                  color: isSelected
                      ? AppColors.primarycolor1
                      : Theme.of(context).colorScheme.secondary,
                  fontSize: 45,
                  fontFamily: "logofont",
                ),
              ),
            if (!isExpiry)
              Icon(
                icon,
                size: 45,
                color: isSelected
                    ? AppColors.primarycolor1
                    : Theme.of(context).colorScheme.secondary,
              ),
            SizedBox(height: (isExpiry && istemplate) ? 8 : 20),
            Text(
              text,
              style: TextStyle(
                fontFamily: "logofont",
                color: isSelected
                    ? AppColors.primarycolor1
                    : Theme.of(context).colorScheme.secondary,
                fontSize: istemplate
                    ? text.length > 7
                        ? 12
                        : 15
                    : 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
