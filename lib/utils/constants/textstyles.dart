import 'package:flutter/material.dart';

class Textstyles {
  static TextStyle getTitleTextStyle(BuildContext context) {
    return TextStyle(
      color: Theme.of(context).colorScheme.secondary,
      fontFamily: "logofont",
      fontSize: 40,
    );
  }

  static TextStyle normaltext(BuildContext context) {
    return TextStyle(
      fontFamily: "logofont",
      fontSize: 20,
      color: Theme.of(context).colorScheme.background,
    );
  }

  static TextStyle normal2(BuildContext context) {
    return TextStyle(
        color: Theme.of(context).colorScheme.secondary,
        fontFamily: "logofont",
        fontSize: 18);
  }
}
