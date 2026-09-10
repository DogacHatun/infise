import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ListWidget extends StatelessWidget {
  final String name;
  final String icon;
  const ListWidget({super.key, required this.name, required this.icon});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
      pressedOpacity: 0.8,
      onPressed: () {},
      padding: const EdgeInsets.only(left: 10, right: 10, top: 5, bottom: 15),
      child: Container(
        width: 100,
        height: 100,
        decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primary,
            borderRadius: BorderRadius.circular(10)),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 15),
              child: Text(
                icon,
                style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontSize: 30,
                    fontFamily: "logofont"),
              ),
            ),
            Text(
              name,
              style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                  fontFamily: "logofont"),
            ),
          ],
        ),
      ),
    );
  }
}
