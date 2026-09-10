import 'package:flutter/material.dart';

class DetailWidget extends StatelessWidget {
  final String text;
  final String text2;
  final bool ispassword;
  const DetailWidget(
      {this.ispassword = false,
      required this.text2,
      required this.text,
      super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10, right: 20, top: 7),
              child: Text(
                text,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontFamily: "logofont",
                ),
              ),
            ),
            if (!ispassword)
              Padding(
                padding: const EdgeInsets.only(right: 15),
                child: Text(
                  text2,
                  style: const TextStyle(fontFamily: "logofont"),
                ),
              ),
            if (ispassword)
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Padding(
                    padding: EdgeInsets.only(right: 15),
                    child: Row(
                      children: [
                        Icon(
                          Icons.arrow_drop_down,
                          size: 30,
                        )
                      ],
                    ),
                  ),
                ],
              ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Divider(
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
      ],
    );
  }
}
