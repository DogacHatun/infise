import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%206/components/detail_widget.dart';
import 'package:infise_apps/screens/menu_screen/pages/account_details/components/detail_widget.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class ReportPage extends StatefulWidget {
  final UserViewModel userViewModel;
  final InRepoFinalData inRepoFinalData;

  const ReportPage(
      {super.key, required this.inRepoFinalData, required this.userViewModel});

  @override
  State<ReportPage> createState() => _ReportPageState();
}

class _ReportPageState extends State<ReportPage> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: CupertinoButton(
            child: Icon(
              Icons.arrow_back_ios_new_rounded,
              color: Theme.of(context).colorScheme.secondary,
            ),
            onPressed: () {
              Navigator.of(context).pop();
            }),
      ),
      body: SingleChildScrollView(
        child: Column(children: [
          const Padding(
            padding: EdgeInsets.only(left: 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Report Details",
                style: TextStyle(fontFamily: "logofont", fontSize: 35),
              ),
            ),
          ),
          const SizedBox(
            height: 70,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Divider(
              color: Theme.of(context).colorScheme.secondary,
              thickness: 1,
            ),
          ),
          DetailWidget(
            text: "${'report'.tr()} UID:",
            text2: widget.inRepoFinalData.inrepoUID,
          ),
          DetailWidget(
            text: "Created at:",
            text2: widget.inRepoFinalData.createdAt,
          ),
          DetailWidget(
            text: "${'choosen_expiry'.tr()}:",
            text2: widget.inRepoFinalData.selectedDay.tr().toString(),
          ),
          DetailWidget(
            text: "${'choosen_indicator'.tr()}:",
            text2: widget.inRepoFinalData.indicator,
          ),
          DetailWidget2(
            text: "${'choosen_sectors'.tr()}:",
            data: widget.inRepoFinalData.sectors
                .map((sector) => tr(sector))
                .toList(),
          ),
          DetailWidget2(
            text: "${"choosen_stocks".tr()}:",
            data: widget.inRepoFinalData.shares,
          ),
          DetailWidget(
            text: "${'risk_range'.tr()}:",
            text2: widget.inRepoFinalData.riskPercent.toString(),
          ),
          DetailWidget(
            text: "${'day_range'.tr()}:",
            text2: widget.inRepoFinalData.dayPercent.toString(),
          ),
          const SizedBox(
            height: 50,
          ),
          const SizedBox(
            height: 20,
          ),
          CupertinoButton(
            onPressed: () {
              Navigator.of(context).pop();
              widget.userViewModel.removeInrepoDatasToDB(
                  widget.userViewModel,
                  widget.userViewModel.user!.userID,
                  widget.inRepoFinalData.inrepoUID);
            },
            child: Container(
              decoration: BoxDecoration(
                  color: AppColors.primarycolor1,
                  borderRadius: BorderRadius.circular(15)),
              constraints: const BoxConstraints(maxHeight: 50, maxWidth: 350),
              alignment: Alignment.center,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.delete_outline,
                    color: Colors.white,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Text(
                    "Delete Report",
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontSize: 16.0,
                      fontFamily: "logofont",
                    ),
                  ),
                ],
              ),
            ),
          ),
        ]),
      ),
    );
  }
}
