import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/menu_screen/pages/settings/components/switch_widget.dart';

class WatchListPage extends StatelessWidget {
  const WatchListPage({super.key});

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
                    "watchlist".tr(),
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontFamily: "logofont",
                        fontSize: 35),
                  ),
                ),
              ),
              SwitchAccButton(
                onChanged: (a) {},
                text: "show_symbol_logos".tr(),
              ),
              Padding(
                padding: const EdgeInsets.only(left: 15, top: 10),
                child: Align(
                  alignment: Alignment.bottomLeft,
                  child: Text(
                    "symbol_screen".tr(),
                    style: TextStyle(
                      color: Colors.grey.shade600,
                      fontSize: 17,
                      fontFamily: "logofont",
                    ),
                  ),
                ),
              ),
              SwitchAccButton(
                onChanged: (a) {},
                text: "show_symbol_screen".tr(),
              ),
              const SizedBox(
                height: 40,
              ),
            ],
          ),
        ]));
  }
}
