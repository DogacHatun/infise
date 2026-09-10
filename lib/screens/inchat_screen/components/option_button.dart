// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class OptionButton extends StatefulWidget {
  final VoidCallback ontap;
  final IconData? icon;
  final String text;
  final int delay;

  const OptionButton({
    super.key,
    required this.ontap,
    required this.icon,
    required this.text,
    this.delay = 0,
  });

  @override
  _OptionButtonState createState() => _OptionButtonState();
}

class _OptionButtonState extends State<OptionButton> {
  bool isPressed = false;

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: EdgeInsets.zero,
      onPressed: () {
        if (!isPressed) {
          setState(() {
            isPressed = true;
          });
          widget.ontap();
        }
        Future.delayed(Duration(seconds: widget.delay), () {
          setState(() {
            isPressed = false;
          });
        });
      },
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Row(
                  children: [
                    widget.icon == Icons.add
                        ? const SizedBox()
                        : Icon(
                            widget.icon,
                            size: 20,
                            color: isPressed
                                ? AppColors.primarycolor1
                                : Theme.of(context).colorScheme.secondary,
                          ),
                    const SizedBox(
                      width: 5,
                    ),
                    Text(
                      widget.text,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontFamily: "logofont",
                        fontSize: 17,
                        color: isPressed
                            ? AppColors.primarycolor1
                            : Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Divider(
              color: isPressed
                  ? AppColors.primarycolor1
                  : Theme.of(context).colorScheme.secondary,
            ),
          ),
        ],
      ),
    );
  }
}
