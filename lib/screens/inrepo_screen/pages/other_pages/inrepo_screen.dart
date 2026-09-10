import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/anonym_acc_screen.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/inrepo_main_page.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class InRepoPage extends StatelessWidget {
  final MarketsViewModel? marketsmodel;
  final UserViewModel userViewModel;
  const InRepoPage(
      {super.key, required this.marketsmodel, required this.userViewModel});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: Column(children: [
        Align(
          alignment: Alignment.center,
          child: Padding(
            padding:
                const EdgeInsets.only(bottom: 15, top: 70, left: 15, right: 15),
            child: Text(
              "Inrepo",
              style: TextStyle(
                color: Theme.of(context).colorScheme.secondary,
                fontFamily: "logofont",
                fontSize: 29,
              ),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          width: 370,
          height: 270,
          decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: Colors.transparent),
          child: Image.asset(
            "assets/images/inrepo0.png",
          ),
        ),
        const SizedBox(
          height: 40,
        ),
        Text(
          "inrepo-0-welcome".tr(),
          style: TextStyle(
            fontFamily: "logofont",
            fontSize: 27,
            color: Theme.of(context).colorScheme.secondary,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Text(
            "inrepo-0-explanation".tr(),
            style: TextStyle(
              fontFamily: "logofont",
              fontSize: 17,
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
        ),
        const SizedBox(
          height: 30,
        ),
        Align(
          alignment: Alignment.centerRight,
          child: CupertinoButton(
            pressedOpacity: 0.7,
            padding: const EdgeInsets.all(10),
            onPressed: () {
              if (FirebaseAuth.instance.currentUser == null ||
                  FirebaseAuth.instance.currentUser!.isAnonymous) {
                Navigator.of(context, rootNavigator: false).push(
                    CupertinoPageRoute(
                        builder: (context) => const CreateAccFirstPage(),
                        maintainState: true));
              } else {
                Navigator.of(context, rootNavigator: false)
                    .push(CupertinoPageRoute(
                        builder: (context) => InrepoMainPage(
                              userViewModel: userViewModel,
                              marketsViewModel: marketsmodel!,
                            ),
                        maintainState: true));
              }
            },
            child: Container(
              decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.secondary,
                  borderRadius: BorderRadius.circular(15)),
              constraints: const BoxConstraints(maxHeight: 60, maxWidth: 100),
              alignment: Alignment.center,
              child: Text(
                "continue".tr(),
                style: TextStyle(
                  color: Theme.of(context).colorScheme.background,
                  fontSize: 16.0,
                  fontFamily: "logofont",
                ),
              ),
            ),
          ),
        ),
      ]),
    );
  }
}
