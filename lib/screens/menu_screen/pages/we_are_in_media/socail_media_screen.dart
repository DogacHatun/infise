import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/menu_screen/pages/we_are_in_media/components/social_media_button.dart';

class SocialMediaPage extends StatelessWidget {
  const SocialMediaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: CupertinoButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Icon(
              Icons.arrow_back_ios_new,
              color: Theme.of(context).colorScheme.secondary,
            )),
      ),
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(
                    left: 5, top: 20, right: 40, bottom: 10),
                child: Text(
                  "weareinsocialmedia".tr(),
                  style: const TextStyle(fontFamily: "logofont", fontSize: 35),
                ),
              ),
            ),
            SocialMediaButton(
              text: "İnstagram",
              logo: Logos.instagram,
              ontap: () {},
            ),
            SocialMediaButton(
              text: "Twitter",
              logo: Logos.twitter,
              ontap: () {},
            ),
            SocialMediaButton(
              text: "Youtube",
              logo: Logos.youtube,
              ontap: () {},
            ),
            SocialMediaButton(
              text: "Telegram",
              logo: Logos.telegram,
              ontap: () {},
            ),
            SocialMediaButton(
              text: "Discord",
              logo: Logos.discord,
              ontap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
