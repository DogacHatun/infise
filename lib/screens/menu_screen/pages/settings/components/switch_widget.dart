import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class SwitchAccButton extends StatelessWidget {
  final String text;
  final IconData? icon;
  final Function(bool value) onChanged;
  const SwitchAccButton({
    super.key,
    this.icon,
    required this.text,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Column(
        children: [
          const SizedBox(
            height: 7,
          ),
          Row(
            children: [
              if (icon != null)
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
                child: Padding(
                  padding: EdgeInsets.only(left: icon != null ? 0 : 15),
                  child: DefaultTextStyle(
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 18,
                        fontFamily: "logofont",
                      ),
                      child: Text(
                        text,
                      )),
                ),
              ),
              Transform.scale(
                scale: 0.8,
                child: CupertinoSwitch(
                  value: true,
                  onChanged: (value) => onChanged(value),
                  activeColor: AppColors.primarycolor1,
                ),
              )
            ],
          ),
          Padding(
            padding: EdgeInsets.only(
              right: 8,
              left: icon != null ? 0 : 15,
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
