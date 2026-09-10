// ignore_for_file: unrelated_type_equality_checks

import 'package:flutter/material.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';

class DetailWidget2 extends StatelessWidget {
  final String text;
  final List<dynamic> data;
  const DetailWidget2({
    super.key,
    required this.text,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Column(children: [
      Row(
        crossAxisAlignment: CrossAxisAlignment.start,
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
        ],
      ),
      Column(crossAxisAlignment: CrossAxisAlignment.end, children: [
        const SizedBox(
          width: 380,
        ),
        for (int i = 0; i < data.length; i++)
          Text(
            "-${data[i] is InRepoData ? data[i].value : data[i]}",
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontFamily: "logofont",
            ),
          ),
      ]),
      Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Divider(
          color: Theme.of(context).colorScheme.secondary,
        ),
      ),
    ]);
  }
}
