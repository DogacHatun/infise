import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SignButton extends StatelessWidget {
  final String text;
  final Function()? onTap;
  const SignButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      padding: const EdgeInsets.only(top: 0, bottom: 10),
      onPressed: onTap,
      child: Container(
        width: 340,
        height: 60,
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.secondary,
            borderRadius: BorderRadius.circular(15)),
        constraints: const BoxConstraints(maxHeight: 60),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            color: Theme.of(context).colorScheme.background,
            fontSize: 16.0,
            fontFamily: "logofont",
          ),
        ),
      ),
    );
  }
}
