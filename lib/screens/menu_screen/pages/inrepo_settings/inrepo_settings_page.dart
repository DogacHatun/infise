import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/menu_screen/pages/inrepo_settings/components/report_widget.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:provider/provider.dart';

class InRepoSettings extends StatefulWidget {
  final BuildContext contextt;
  const InRepoSettings({super.key, required this.contextt});

  @override
  State<InRepoSettings> createState() => _InRepoSettingsState();
}

class _InRepoSettingsState extends State<InRepoSettings> {
  late UserViewModel usermodel;

  @override
  void initState() {
    usermodel = Provider.of<UserViewModel>(widget.contextt);

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> buildReportWidgets() {
      return List.generate(
        usermodel.user!.inrepos!.length,
        (index) {
          var inrepoData = usermodel.user!.inrepos![index];

          return ReportWidget(
            userViewModel: usermodel,
            inRepoFinalData: InRepoFinalData(
              createdAt: inrepoData['created_at'] ?? "",
              dayPercent: inrepoData['dayPercent'],
              indicator: inrepoData['indicator'],
              sectors: inrepoData['sectors'],
              inrepoUID: inrepoData['inrepoUID'],
              riskPercent: inrepoData['riskPercent'],
              selectedDay: inrepoData['selectedDay'],
              shares: inrepoData['shares'],
            ),
            index: (index + 1).toString(),
            title: "${"report".tr()}-${index + 1}",
            subtitle: inrepoData['inrepoUID'] ?? "",
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Row(
          children: [
            CupertinoButton(
                onPressed: () => Navigator.of(context).pop(),
                child: Icon(
                  Icons.arrow_back_ios_new,
                  color: Theme.of(context).colorScheme.secondary,
                )),
          ],
        ),
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(
                  left: 5, top: 20, right: 40, bottom: 10),
              child: Text(
                "inreposettings".tr(),
                style: const TextStyle(fontFamily: "logofont", fontSize: 35),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: Padding(
                  padding: const EdgeInsets.only(
                      left: 5, top: 20, right: 40, bottom: 10),
                  child: Text(
                    "my_reports".tr(),
                    style:
                        const TextStyle(fontFamily: "logofont", fontSize: 20),
                  ),
                ),
              ),
              CupertinoButton(
                pressedOpacity: 0.7,
                padding: EdgeInsets.zero,
                onPressed: () {},
                child: Align(
                  alignment: Alignment.centerRight,
                  child: Padding(
                    padding: const EdgeInsets.only(
                        left: 5, top: 20, right: 20, bottom: 10),
                    child: Text(
                      "create_a_report".tr(),
                      style: const TextStyle(
                          fontFamily: "logofont",
                          fontSize: 17,
                          color: AppColors.primarycolor1),
                    ),
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 5,
            ),
            child: Divider(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
                child: Column(
              children: usermodel.user!.inrepos!.isNotEmpty
                  ? buildReportWidgets()
                  : [
                      Text(
                        "no_report_has_been_created_yet".tr(),
                        style: const TextStyle(
                            fontFamily: "logofont",
                            fontSize: 20,
                            color: Colors.white),
                      )
                    ],
            )),
          ),
        ],
      ),
    );
  }
}
