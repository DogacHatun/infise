// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/inrepo_screen/components/select_button.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%201/components/day_picker.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';

class ProcessPage1 extends StatefulWidget {
  final InrepoPageListServices inrepoPageListServices;
  const ProcessPage1({
    super.key,
    required this.inrepoPageListServices,
  });

  @override
  State<ProcessPage1> createState() => _ProcessPage1State();
}

class _ProcessPage1State extends State<ProcessPage1> {
  @override
  void initState() {
    widget.inrepoPageListServices.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        body: SafeArea(
          child: Column(children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  "1/6",
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: "logofont",
                  ),
                ),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              "page-1-question".tr(),
              style: const TextStyle(
                fontSize: 22,
                fontFamily: "logofont",
              ),
            ),
            const SizedBox(
              height: 27,
            ),
            Divider(
              color: Theme.of(context).colorScheme.secondary,
              height: 1,
            ),
            const SizedBox(
              height: 15,
            ),
            Column(children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SelectButton(
                    isExpiry: true,
                    iconText: "1",
                    ontap: () {
                      widget.inrepoPageListServices
                          .changeDayP1(InRepoData("daily"));
                    },
                    text: "daily".tr(),
                    icon: Icons.add,
                    isSelected:
                        widget.inrepoPageListServices.selectedData.value ==
                            "daily",
                  ),
                  SelectButton(
                    isExpiry: true,
                    iconText: "7",
                    ontap: () {
                      widget.inrepoPageListServices
                          .changeDayP1(InRepoData("weekly"));
                    },
                    text: "weekly".tr(),
                    icon: Icons.add,
                    isSelected:
                        widget.inrepoPageListServices.selectedData.value ==
                            "weekly",
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  SelectButton(
                    isExpiry: true,
                    iconText: "30",
                    ontap: () {
                      widget.inrepoPageListServices
                          .changeDayP1(InRepoData("monthly"));
                    },
                    text: "monthly".tr(),
                    icon: Icons.add,
                    isSelected:
                        widget.inrepoPageListServices.selectedData.value ==
                            "monthly",
                  ),
                  SelectButton(
                    isExpiry: true,
                    iconText: "90",
                    ontap: () {
                      widget.inrepoPageListServices
                          .changeDayP1(InRepoData("quarterly"));
                    },
                    text: "quarterly".tr(),
                    icon: Icons.add,
                    isSelected:
                        widget.inrepoPageListServices.selectedData.value ==
                            "quarterly",
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(mainAxisAlignment: MainAxisAlignment.start, children: [
                const SizedBox(
                  width: 10,
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: SelectButton(
                    isExpiry: true,
                    iconText: widget.inrepoPageListServices.otherDay.toString(),
                    ontap: () {
                      widget.inrepoPageListServices
                          .changeDayP1(InRepoData("other"));
                      showCupertinoModalPopup(
                          context: context,
                          builder: (_) => DayPicker(
                                inrepoPageListServices:
                                    widget.inrepoPageListServices,
                              ));
                    },
                    isSelected:
                        widget.inrepoPageListServices.selectedData.value ==
                            "other",
                    text: '${'other'.tr()} (${'day'.tr()})',
                    icon: Icons.add,
                  ),
                ),
              ]),
              const SizedBox(
                height: 15,
              ),
            ]),
          ]),
        ));
  }
}
