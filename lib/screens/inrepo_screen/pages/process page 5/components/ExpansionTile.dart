// ignore_for_file: public_member_api_docs, sort_constructors_first
// ignore_for_file: file_names

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';

class CustomExpansionTile extends StatefulWidget {
  final bool Function(InRepoData a) toggleCheckbox;
  final InRepoData value;
  final bool isSelected;
  final String title;
  final String subtitle;
  final String information;

  const CustomExpansionTile({
    super.key,
    required this.value,
    required this.title,
    required this.subtitle,
    required this.information,
    required this.toggleCheckbox,
    required this.isSelected,
  });

  @override
  State<CustomExpansionTile> createState() => _CustomExpansionTileState();
}

class _CustomExpansionTileState extends State<CustomExpansionTile> {
  late bool ischecked;
  void initIsSelected() {
    if (widget.isSelected) {
      ischecked = true;
    } else {
      ischecked = false;
    }
  }

  @override
  void initState() {
    super.initState();

    initIsSelected();
  }

  bool isExpanded = false;

  @override
  Widget build(BuildContext context) {
    initIsSelected();

    return Theme(
      data: ThemeData(
          splashFactory: NoSplash.splashFactory,
          splashColor: Colors.transparent),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
        child: Container(
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(10)),
          child: ExpansionTile(
            shape: const RoundedRectangleBorder(
              side: BorderSide.none,
            ),
            backgroundColor: Colors.transparent,
            onExpansionChanged: (value) {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            initiallyExpanded: isExpanded,
            title: Text(
              widget.title,
              style: TextStyle(
                fontFamily: "logofont",
                fontSize: 20,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            subtitle: Text(
              widget.subtitle,
              style: TextStyle(
                fontFamily: "logofont",
                fontSize: 20,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
            trailing: SizedBox(
              width: 40,
              height: 45,
              child: Transform.scale(
                scale: 1.7,
                child: CupertinoCheckbox(
                  checkColor: Colors.white,
                  inactiveColor: Theme.of(context).colorScheme.secondary,
                  activeColor: AppColors.primarycolor1,
                  value: ischecked,
                  shape: const CircleBorder(),
                  onChanged: (bool? value) {
                    var a = widget.toggleCheckbox(widget.value);
                    if (a) {
                      setState(() {
                        ischecked = !ischecked;
                      });
                    } else {
                      debugPrint("max 3 ");
                    }
                  },
                ),
              ),
            ),
            children: <Widget>[
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Divider(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
              SizedBox(
                height: 130,
                width: 370,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.information,
                      style: TextStyle(
                        fontFamily: "logofont",
                        fontSize: 18,
                        color: Theme.of(context).colorScheme.secondary,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
