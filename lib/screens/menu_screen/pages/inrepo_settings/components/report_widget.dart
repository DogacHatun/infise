import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/menu_screen/pages/inrepo_settings/components/report_page.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class ReportWidget extends StatelessWidget {
  final InRepoFinalData inRepoFinalData;
  final String title;
  final String subtitle;
  final String index;
  final UserViewModel userViewModel;

  const ReportWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.index,
    required this.inRepoFinalData,
    required this.userViewModel,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      splashColor: Colors.transparent,
      splashFactory: NoSplash.splashFactory,
      highlightColor: Colors.transparent,
      onTap: () {
        Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (context) {
              return ReportPage(
                userViewModel: userViewModel,
                inRepoFinalData: inRepoFinalData,
              );
            },
          ),
        );
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 8, right: 10, top: 5),
                      child: CircleAvatar(
                        radius: 18,
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        child: Text(
                          index,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontFamily: "logofont",
                          ),
                        ),
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 17),
                        ),
                        Text(
                          subtitle,
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 15),
                        ),
                      ],
                    ),
                  ],
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              child: Divider(
                thickness: 0.5,
                color: Theme.of(context).colorScheme.secondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
