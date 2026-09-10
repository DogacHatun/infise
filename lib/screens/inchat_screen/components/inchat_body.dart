// ignore_for_file: library_private_types_in_public_api, no_leading_underscores_for_local_identifiers, prefer_typing_uninitialized_variables, unused_local_variable, unused_element
import 'dart:math';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/inchat_screen/components/chat_bubble.dart';
import 'package:infise_apps/screens/inchat_screen/components/option_button.dart';
import 'package:infise_apps/services/inchat_services/inchat_notifier.dart';

class InchatBody extends StatefulWidget {
  final ChatProvider chatNotifier;
  const InchatBody({super.key, required this.chatNotifier});

  @override
  _InchatBodyState createState() => _InchatBodyState();
}

class _InchatBodyState extends State<InchatBody> {
  @override
  Widget build(BuildContext context) {
    widget.chatNotifier.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    Random random = Random();
    int delay = random.nextInt(2) + 1;
    return SingleChildScrollView(
        physics: const ScrollPhysics(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.chatNotifier.pageName,
                  style: const TextStyle(
                      color: CupertinoColors.white,
                      fontFamily: "logofont",
                      fontSize: 15),
                ),
              ),
            ),
            ChatBubble(
              text: Text(
                "hi_how_can_i_help_you".tr(),
                style: const TextStyle(
                    color: CupertinoColors.white,
                    fontFamily: "logofont",
                    fontSize: 13),
              ),
              isresponse: false,
            ),
            Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(children: <Widget>[
                  OptionButton(
                    delay: delay,
                    ontap: () {
                      if (mounted && widget.chatNotifier.isProcessing) {
                      } else {
                        widget.chatNotifier.sendDialog(
                          "creating_a_portfolio",
                        );
                      }
                    },
                    text: "creating_a_portfolio".tr(),
                    icon: Icons.pie_chart_outline,
                  ),
                  OptionButton(
                    delay: delay,
                    ontap: () {
                      if (mounted && widget.chatNotifier.isProcessing) {
                      } else {
                        widget.chatNotifier.sendDialog(
                          "stock_technical_data",
                        );
                      }
                    },
                    text: "stock_technical_data".tr(),
                    icon: EvaIcons.bar_chart,
                  ),
                  OptionButton(
                    delay: delay,
                    ontap: () {
                      if (mounted && widget.chatNotifier.isProcessing) {
                      } else {
                        widget.chatNotifier.sendDialog(
                          "financial_advice",
                        );
                      }
                    },
                    text: "financial_advice".tr(),
                    icon: Bootstrap.robot,
                  ),
                ])),
            Column(
              children: List.generate(
                widget.chatNotifier.messageWidgets.length,
                (index) => widget.chatNotifier.messageWidgets[index],
              ),
            )
          ],
        ));
  }
}
