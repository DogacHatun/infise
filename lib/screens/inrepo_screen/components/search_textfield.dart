import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SearchTfield extends StatelessWidget {
  final TextEditingController controller;
  final Function(String a) ontap;

  const SearchTfield({
    required this.controller,
    super.key, // Correct placement of key
    required this.ontap,
  }); // super(key: key) added here

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 20),
      child: TextFormField(
        controller: controller,
        onChanged: (a) => ontap(a),
        textAlignVertical: TextAlignVertical.center,
        style: TextStyle(
          color: Theme.of(context).colorScheme.secondary,
          fontFamily: 'appfont',
        ),
        textAlign: TextAlign.start,
        cursorColor: Theme.of(context).colorScheme.secondary,
        decoration: InputDecoration(
          fillColor: Colors.grey,
          isDense: true,
          prefixIcon: Icon(
            Icons.search,
            color: Theme.of(context).colorScheme.tertiary,
            size: 25,
          ),
          contentPadding:
              const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
          hintText: "search".tr(),
          hintStyle: TextStyle(
            color: Theme.of(context).colorScheme.secondary,
            fontSize: 12,
            fontFamily: "font1",
            fontWeight: FontWeight.bold,
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.secondary,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(
              color: Theme.of(context).colorScheme.secondary,
            ),
            borderRadius: BorderRadius.circular(10),
          ),
        ),
      ),
    );
  }
}
