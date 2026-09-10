import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/inchat_screen/components/select_widget.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/services/inchat_services/inchat_notifier.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class DrawerW extends StatefulWidget {
  final UserViewModel user;
  const DrawerW({super.key, required this.user});

  @override
  State<DrawerW> createState() => _DrawerWState();
}

class _DrawerWState extends State<DrawerW> {
  final InchatPageServices pageListProvider = locator<InchatPageServices>();

  @override
  void initState() {
    if (!pageListProvider.isPagesInitialized) {
      pageListProvider.initPages();
    }
    pageListProvider.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    pageListProvider.currentPage.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pageWidgets = [];

    for (int i = 0; i < pageListProvider.pageList.length; i++) {
      pageWidgets.add(SelectWidget(
        text: pageListProvider.pageList[i].pageName,
        onPressed: () {
          Navigator.of(context).pop();
          pageListProvider.setPage(pageListProvider.pageList[i]);
        },
        isSelected:
            pageListProvider.currentPage == pageListProvider.pageList[i],
        onSetRename: (String newName) {
          debugPrint("New Name: $newName");
        },
      ));
    }
    return Drawer(
      width: 270,
      backgroundColor: Theme.of(context).colorScheme.primary,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8, top: 15, bottom: 3),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                if (widget.user.checkUser())
                  Text(
                    "${widget.user.user!.name} ${widget.user.user!.surname.substring(0, 1)}.",
                    style: const TextStyle(
                        color: Colors.white, fontFamily: "logofont"),
                  ),
                if (!widget.user.checkUser())
                  Text(
                    "no_account_created_yet".tr(),
                    style: const TextStyle(
                        color: Colors.white, fontFamily: "logofont"),
                  ),
                const SizedBox(
                  width: 5,
                ),
                CircleAvatar(
                  radius: 16,
                  child: ClipOval(
                    child: Image.asset(
                      'assets/images/infise_logo.jpg',
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          CupertinoButton(
            onPressed: () {
              Navigator.of(context).pop();

              pageListProvider.createPage();
            },
            padding: EdgeInsets.zero,
            child: Container(
              width: 170,
              height: 40,
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: AppColors.primarycolor1,
                borderRadius: BorderRadius.circular(15),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(
                    EvaIcons.file_add_outline,
                    color: CupertinoColors.white,
                    size: 20,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    "add_new_chat".tr(),
                    style: const TextStyle(
                        color: CupertinoColors.white,
                        fontFamily: "logofont",
                        fontSize: 15),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 5),
            child: Divider(
              color: Theme.of(context).colorScheme.secondary,
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(left: 10),
            child: Align(
              alignment: Alignment.topLeft,
              child: Text(
                "${"number_of_pages_available".tr()}: ${pageListProvider.pageList.length}",
                style: const TextStyle(
                    color: Colors.white, fontFamily: "logofont", fontSize: 12),
              ),
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          SingleChildScrollView(
            child: Column(
              children: pageWidgets,
            ),
          )
        ],
      ),
    );
  }
}
