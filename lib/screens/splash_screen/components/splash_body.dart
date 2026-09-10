import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class SplashPageAnimation extends StatefulWidget {
  const SplashPageAnimation({super.key});

  @override
  State<SplashPageAnimation> createState() => _SplashPageAnimationState();
}

class _SplashPageAnimationState extends State<SplashPageAnimation> {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(13),
            color: AppColors.primarycolor1,
          ),
          child: Icon(
            Icons.lock_outline,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        const SizedBox(
          height: 15,
        ),
        Text(
          "splashtext".tr(),
          style: TextStyle(
            fontFamily: "font1",
            color: Theme.of(context).colorScheme.secondary,
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}
