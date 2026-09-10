// ignore_for_file: non_constant_identifier_names

import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';

class SectorButton extends StatelessWidget {
  final List<InRepoData> list;
  final String text;
  final IconData icon;
  final bool isSelected;
  final Function()? ontap;
  final bool istemplate;

  const SectorButton(
      {required this.isSelected,
      required this.list,
      required this.ontap,
      required this.text,
      required this.icon,
      this.istemplate = false,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.only(left: 10, right: 10, top: 10),
      height: istemplate ? 120 : 170,
      width: istemplate ? 120 : 185,
      child: ElevatedButton(
        onPressed: ontap,
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.only(left: 8, right: 8, top: 10),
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
            Icon(
              icon,
              size: 45,
              color: isSelected
                  ? AppColors.primarycolor1
                  : Theme.of(context).colorScheme.secondary,
            ),
            const SizedBox(height: 20),
            Text(
              text,
              style: TextStyle(
                fontFamily: "logofont",
                color: isSelected
                    ? AppColors.primarycolor1
                    : Theme.of(context).colorScheme.secondary,
                fontSize: istemplate ? 15 : 20,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
