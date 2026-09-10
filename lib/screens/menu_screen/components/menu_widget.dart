import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'package:infise_apps/utils/constants/textstyles.dart';

class MenuWidget extends StatelessWidget {
  const MenuWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CupertinoButton(
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 5),
        pressedOpacity: 0.7,
        onPressed: () {},
        child: Container(
          height: 67,
          width: double.infinity,
          decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.secondary,
              borderRadius: BorderRadius.circular(8)),
          child: Row(
            children: [
              Column(
                children: [
                  if (context.locale == const Locale("tr", "TR"))
                    Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: DefaultTextStyle(
                          style: TextStyle(
                            fontFamily: "logofont",
                            fontSize: 20,
                            color: Theme.of(context).colorScheme.background,
                          ),
                          child: Text(
                            "start_free_trial".tr().toString(),
                          )),
                    ),
                  if (context.locale == const Locale("en", "US"))
                    Padding(
                      padding: const EdgeInsets.only(
                          left: 20, right: 45, top: 20, bottom: 20),
                      child: DefaultTextStyle(
                          style: Textstyles.normaltext(context),
                          child: Text(
                            "start_free_trial".tr(),
                          )),
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(left: 38),
                child: Container(
                  height: 30,
                  width: 110,
                  decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.background,
                      borderRadius: BorderRadius.circular(5)),
                  child: Center(
                    child: DefaultTextStyle(
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontFamily: "logofont",
                          fontWeight: FontWeight.bold),
                      child: Text(
                        "upgrade".tr(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
