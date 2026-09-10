import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class NotificationSettingPage extends StatelessWidget {
  const NotificationSettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.transparent,
          leading: CupertinoButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Icon(
                Icons.arrow_back_ios_new,
                color: Theme.of(context).colorScheme.secondary,
              )),
        ),
        body: Column(children: [
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 10, bottom: 40),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    "notificationsettings".tr(),
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontFamily: "logofont",
                        fontSize: 35),
                  ),
                ),
              ),
            ],
          ),
        ]));
  }
}
