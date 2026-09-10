// ignore_for_file: prefer_typing_uninitialized_variables

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/inchat_screen/components/drawer.dart';
import 'package:infise_apps/screens/inchat_screen/components/inchat_body.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/services/inchat_services/inchat_notifier.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class InchatPage extends StatefulWidget {
  final UserViewModel userViewModel;
  const InchatPage({super.key, required this.userViewModel});

  @override
  State<InchatPage> createState() => _InchatPageState();
}

final InchatPageServices pageListProvider = locator<InchatPageServices>();

class _InchatPageState extends State<InchatPage> {
  var currentPage;
  @override
  void initState() {
    currentPage = pageListProvider.currentPage;
    pageListProvider.addListener(() {
      if (mounted) {
        setState(() {
          currentPage = pageListProvider.currentPage;
        });
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: CupertinoButton(
              onPressed: () {
                if (mounted) {
                  setState(() {
                    pageListProvider.currentPage.clearMessages();
                  });
                }

                debugPrint('Temizlendi');
              },
              child: Icon(
                EvaIcons.trash_2_outline,
                size: 25,
                color: Theme.of(context).colorScheme.secondary,
              )),
          title: Text(
            "Inchat",
            style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
              fontFamily: "logofont",
              fontSize: 25,
            ),
          ),
          centerTitle: true,
        ),
        endDrawer: DrawerW(
          user: widget.userViewModel,
        ),
        body: InchatBody(
          chatNotifier: currentPage,
        ),
      ),
    );
  }
}
