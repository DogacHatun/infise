import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:infise_apps/utils/constants/textstyles.dart';

class MenuButton extends StatelessWidget {
  final IconData icon;
  final Widget text;
  final Function()? onTap;
  const MenuButton({
    super.key,
    required this.onTap,
    required this.icon,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      pressedOpacity: 1,
      onPressed: onTap,
      child: Container(
          height: 85,
          width: 170,
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(10)),
          child: Align(
            alignment: Alignment.bottomLeft,
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    icon,
                    size: 26,
                    color: Theme.of(context).colorScheme.secondary,
                  ),
                  DefaultTextStyle(
                    style: Textstyles.normal2(context),
                    child: text,
                  ),
                ],
              ),
            ),
          )),
    );
  }
}
