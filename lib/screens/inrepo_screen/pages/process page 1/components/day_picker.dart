import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';

class DayPicker extends StatefulWidget {
  final InrepoPageListServices inrepoPageListServices;

  const DayPicker({
    super.key,
    required this.inrepoPageListServices,
  });

  @override
  State<DayPicker> createState() => _DayPickerState();
}

class _DayPickerState extends State<DayPicker> {
  int selectedValue = 1;

  @override
  Widget build(BuildContext context) {
    return Container(
        height: 250,
        color: Colors.white,
        child: Column(children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.transparent,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DefaultTextStyle(
                  style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                      fontFamily: "logofont"),
                  child: Text(
                    '${"selected_value".tr()}: ${widget.inrepoPageListServices.otherDay}',
                  ),
                ),
                TextButton(
                  onPressed: () {
                    widget.inrepoPageListServices.changeOtherP1(selectedValue);
                    Navigator.of(context).pop();
                  },
                  child: Text(
                    'okay'.tr(),
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                        fontFamily: "logofont"),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
              child: CupertinoPicker(
                  backgroundColor: Colors.white,
                  onSelectedItemChanged: (int value) {
                    setState(() {
                      selectedValue = value + 1;
                    });
                  },
                  itemExtent: 30,
                  scrollController: FixedExtentScrollController(),
                  children: List<Widget>.generate(100, (index) {
                    return Center(
                      child: Text(
                        (index + 1).toString(),
                        style:
                            const TextStyle(fontSize: 20, color: Colors.black),
                      ),
                    );
                  })))
        ]));
  }
}
