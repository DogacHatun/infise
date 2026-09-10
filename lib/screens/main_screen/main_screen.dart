// ignore_for_file: public_member_api_docs, sort_constructors_first, must_be_immutable, deprecated_member_use, use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/home_screen/home_screen.dart';
import 'package:infise_apps/screens/inchat_screen/inchat_screen.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/other_pages/inrepo_screen.dart';
import 'package:infise_apps/screens/main_screen/custom_navbar.dart';
import 'package:infise_apps/screens/main_screen/tab_items.dart';
import 'package:infise_apps/screens/markets_screen/markets_screen.dart';
import 'package:infise_apps/screens/menu_screen/menu_screen.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class MainPage extends StatefulWidget {
  final UserViewModel user;
  final MarketsViewModel? marketsModel;
  const MainPage({
    super.key,
    required this.user,
    this.marketsModel,
  });

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  TabItem currentTab = TabItem.main;

  Map<TabItem, GlobalKey<NavigatorState>> navigatorKeys = {
    TabItem.main: GlobalKey<NavigatorState>(),
    TabItem.markets: GlobalKey<NavigatorState>(),
    TabItem.inrepo: GlobalKey<NavigatorState>(),
    TabItem.inchat: GlobalKey<NavigatorState>(),
    TabItem.menu: GlobalKey<NavigatorState>()
  };
  Map<TabItem, Widget> tumPageler() {
    return {
      TabItem.main: HomePage(
        marketsViewModel: widget.marketsModel,
      ),
      TabItem.markets: MarketsPage(
        marketsViewModel: widget.marketsModel,
      ),
      TabItem.inrepo: InRepoPage(
        userViewModel: widget.user,
        marketsmodel: widget.marketsModel,
      ),
      TabItem.inchat:  InchatPage(userViewModel: widget.user,),
      TabItem.menu: AccPage(
        usermodel: widget.user,
      )
    };
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async =>
          !await navigatorKeys[currentTab]!.currentState!.maybePop(),
      child: CustomNavBar(
          navigatorKeys: navigatorKeys,
          sayfaOlusturucu: tumPageler(),
          currentTab: currentTab,
          onSelected: (secilentab) {
            setState(() {
              currentTab = secilentab;
            });
          }),
    );
  }
}
