import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/anonym_acc_screen.dart';
import 'package:infise_apps/screens/menu_screen/components/acc_button.dart';
import 'package:infise_apps/screens/menu_screen/components/language_and_theme_acc_button.dart';
import 'package:infise_apps/screens/menu_screen/pages/settings/pages/chart_settings_page.dart';
import 'package:infise_apps/screens/menu_screen/pages/settings/pages/notification_settings_page.dart';
import 'package:infise_apps/screens/menu_screen/pages/settings/pages/wathclist_page.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class SettingsPage extends StatelessWidget {
  final UserViewModel userModel;
  const SettingsPage({super.key, required this.userModel});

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
      body: ListView.builder(
          itemCount: 1,
          itemBuilder: (BuildContext context, int index) {
            return Column(children: [
              Column(
                children: [
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Padding(
                      padding: const EdgeInsets.only(
                          left: 5, top: 20, right: 40, bottom: 10),
                      child: Text(
                        "settings".tr(),
                        style: const TextStyle(
                            fontFamily: "logofont", fontSize: 35),
                      ),
                    ),
                  ),
                  const SizedBox(
                    height: 40,
                  ),
                  AccButton(
                      onTap: () {
                        if (userModel.checkUser()) {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) {
                                return const WatchListPage();
                              },
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) {
                                return const CreateAccFirstPage();
                              },
                            ),
                          );
                        }
                      },
                      icon: EvaIcons.star_outline,
                      text: "watchlistsettings".tr().toString()),
                  AccButton(
                      onTap: () {
                        if (userModel.checkUser()) {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) {
                                return const ChartSettingsPage();
                              },
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) {
                                return const CreateAccFirstPage();
                              },
                            ),
                          );
                        }
                      },
                      icon: EvaIcons.pie_chart_outline,
                      text: "chart".tr()),
                  const SizedBox(
                    height: 40,
                  ),
                  AccButton(
                      onTap: () {
                        if (userModel.checkUser()) {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) {
                                return const NotificationSettingPage();
                              },
                            ),
                          );
                        } else {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) {
                                return const CreateAccFirstPage();
                              },
                            ),
                          );
                        }
                      },
                      icon: OctIcons.unmute_16,
                      text: "notificationsettings".tr()),
                  LanguageAccButton(
                    isDarkMode: false,
                    onEnSelected: () {
                      context.setLocale(const Locale("en", "US"));
                    },
                    onTrSelected: () {
                      context.setLocale(const Locale("tr", "TR"));
                    },
                    icon: EvaIcons.globe_outline,
                    text: "language".tr(),
                  ),
                  const SizedBox(
                    height: 30,
                  ),
                  Visibility(
                    visible: userModel.checkUser(),
                    child: AccButton(
                        isRed: true,
                        onTap: () {},
                        icon: EvaIcons.person_delete_outline,
                        text: "delete_acc".tr()),
                  ),
                ],
              ),
            ]);
          }),
    );
  }
}
