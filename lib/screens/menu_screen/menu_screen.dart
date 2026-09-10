// ignore_for_file: public_member_api_docs, sort_constructors_first, use_build_context_synchronously
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/anonym_acc_screen.dart';
import 'package:infise_apps/screens/menu_screen/components/acc_button.dart';
import 'package:infise_apps/screens/menu_screen/components/language_and_theme_acc_button.dart';
import 'package:infise_apps/screens/menu_screen/components/menubutton.dart';
import 'package:infise_apps/screens/menu_screen/components/menu_widget.dart';
import 'package:infise_apps/screens/menu_screen/components/quit_sheet.dart';
import 'package:infise_apps/screens/menu_screen/pages/Inchat_page/inchat_settings_screen.dart';
import 'package:infise_apps/screens/menu_screen/pages/account_details/acc_detail_screen.dart';
import 'package:infise_apps/screens/menu_screen/pages/inrepo_settings/inrepo_settings_page.dart';
import 'package:infise_apps/screens/menu_screen/pages/notifications/notifications_screen.dart';
import 'package:infise_apps/screens/menu_screen/pages/settings/settings_screen.dart';
import 'package:infise_apps/screens/menu_screen/pages/sign_in/sign_in_main.dart';
import 'package:infise_apps/screens/menu_screen/pages/we_are_in_media/socail_media_screen.dart';
import 'package:infise_apps/utils/constants/textstyles.dart';
import 'package:infise_apps/utils/constants/theme/theme_provider.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class AccPage extends StatefulWidget {
  final UserViewModel usermodel;
  const AccPage({
    super.key,
    required this.usermodel,
  });

  @override
  State<AccPage> createState() => _AccPageState();
}

class _AccPageState extends State<AccPage> {
  @override
  void initState() {
    super.initState();
    widget.usermodel.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: ListView(
          children: [
            const SizedBox(
              height: 20,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10),
              child: DefaultTextStyle(
                  style: Textstyles.getTitleTextStyle(context),
                  child: Text("menu".tr())),
            ),
            const SizedBox(
              height: 15,
            ),
            const MenuWidget(),
            const SizedBox(
              height: 10,
            ),
            Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    if (!widget.usermodel.checkUser())
                      MenuButton(
                        icon: OctIcons.person_16,
                        text: Text("signin".tr()),
                        onTap: () {
                          Navigator.push(
                              context,
                              CupertinoPageRoute(
                                  builder: (context) =>
                                      const SignInMainPage()));
                        },
                      )
                    else
                      MenuButton(
                        icon: EvaIcons.person_done_outline,
                        text: Text(
                          "${"hi".tr()}, ${widget.usermodel.user == null ? "" : widget.usermodel.user!.name}",
                          style: const TextStyle(fontSize: 16),
                        ),
                        onTap: () {},
                      ),
                    MenuButton(
                        icon: OctIcons.gear_16,
                        text: Text("settings".tr()),
                        onTap: () {
                          Navigator.push(
                            context,
                            CupertinoPageRoute(
                              builder: (context) {
                                return SettingsPage(
                                  userModel: widget.usermodel,
                                );
                              },
                            ),
                          );
                        })
                  ],
                ),
                const SizedBox(
                  height: 50,
                ),
                AccButton(
                  onTap: () {
                    if (widget.usermodel.checkUser()) {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) {
                            return AccDetailPage(
                              contextt: context,
                            );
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
                  icon: EvaIcons.person_outline,
                  text: "accountdetails".tr(),
                ),
                AccButton(
                  onTap: () {
                    if (widget.usermodel.checkUser()) {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) {
                            return InRepoSettings(
                              contextt: context,
                            );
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
                  icon: OctIcons.hubot_16,
                  text: "inreposettings".tr(),
                ),
                AccButton(
                  onTap: () {
                    if (widget.usermodel.checkUser()) {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) {
                            return const NotificationsSettingsPage();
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
                  icon: EvaIcons.bell_outline,
                  text: "notifications".tr(),
                ),
                AccButton(
                  onTap: () {
                    if (widget.usermodel.checkUser()) {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (context) {
                            return const InchatSettingsPage();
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
                  icon: EvaIcons.message_circle_outline,
                  text: "inchatsettings".tr(),
                ),
                const SizedBox(
                  height: 30,
                ),
                AccButton(
                  onTap: () {
                    Navigator.push(
                      context,
                      CupertinoPageRoute(
                        builder: (context) {
                          return const SocialMediaPage();
                        },
                      ),
                    );
                  },
                  icon: OctIcons.link_16,
                  text: "weareinsocialmedia".tr(),
                ),
                AccButton(
                  onTap: () {},
                  icon: EvaIcons.star_outline,
                  text: "rateus".tr(),
                ),
                Consumer(builder: (context, ref, child) {
                  return LanguageAccButton(
                    isDarkMode: true,
                    onThemeChanged: (value) {
                      ref
                          .read(appThemeStateNotifier.notifier)
                          .changeTheme(value);
                    },
                    icon: EvaIcons.moon_outline,
                    text: "darktheme".tr(),
                  );
                })
              ],
            ),
            const SizedBox(
              height: 30,
            ),
            AccButton(
              onTap: () {},
              icon: EvaIcons.message_circle_outline,
              text: "helpcenter".tr(),
            ),
            SizedBox(
              height: widget.usermodel.checkUser() ? 40 : 15,
            ),
            Visibility(
              visible: widget.usermodel.checkUser(),
              child: AccButton(
                isRed: true,
                onTap: () {
                  showCupertinoModalPopup(
                      barrierColor: Colors.transparent,
                      context: context,
                      builder: (_) => QuitSheet(
                            contextt: context,
                            usermodel: widget.usermodel,
                          ));
                },
                icon: OctIcons.sign_out_16,
                text: "quit".tr(),
                showConfirmationDialog: true,
              ),
            ),
            const SizedBox(
              height: 20,
            ),
          ],
        ),
      ),
    );
  }
}
