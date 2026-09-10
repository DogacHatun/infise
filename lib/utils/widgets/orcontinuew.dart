import 'package:flutter/material.dart';

class OrContinueW extends StatelessWidget {
  final Icon icon;
  final String text;
  final String heroTag;
  final VoidCallback ontap;
  const OrContinueW(
      {super.key,
      required this.icon,
      required this.text,
      required this.ontap,
      required this.heroTag});

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton.extended(
      elevation: 0,
      heroTag: heroTag,
      onPressed: ontap,
      icon: icon,
      label: Text(
        text,
        style: const TextStyle(fontFamily: "logofont"),
      ),
      backgroundColor: Theme.of(context).colorScheme.primary,
      foregroundColor: Theme.of(context).colorScheme.secondary,
      splashColor: Colors.transparent,
      hoverColor: Colors.transparent,
    );
  }
}
