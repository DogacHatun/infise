import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/main_screen/tab_items.dart';
import 'package:infise_apps/utils/constants/colors.dart';

class CustomNavBar extends StatelessWidget {
  final TabItem currentTab;
  final ValueChanged<TabItem> onSelected;
  final Map<TabItem, Widget> sayfaOlusturucu;
  final Map<TabItem, GlobalKey<NavigatorState>> navigatorKeys;
  const CustomNavBar(
      {super.key,
      required this.currentTab,
      required this.onSelected,
      required this.sayfaOlusturucu,
      required this.navigatorKeys});

  @override
  Widget build(BuildContext context) {
    return CupertinoTabScaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        tabBar: CupertinoTabBar(
          onTap: (i) => onSelected(TabItem.values[i]),
          iconSize: 28,
          backgroundColor: Theme.of(context).colorScheme.background,
          inactiveColor: Theme.of(context).colorScheme.secondary,
          activeColor: AppColors.primarycolor1,
          items: [
            _navItemOlustur(TabItem.main),
            _navItemOlustur(TabItem.markets),
            _navItemOlustur(TabItem.inrepo),
            _navItemOlustur(TabItem.inchat),
            _navItemOlustur(TabItem.menu),
          ],
        ),
        tabBuilder: (BuildContext context, int index) {
          final gosterilecekItem = TabItem.values[index];
          return CupertinoTabView(
            navigatorKey: navigatorKeys[gosterilecekItem],
            builder: (context) {
              return sayfaOlusturucu[gosterilecekItem]!;
            },
          );
        });
  }

  BottomNavigationBarItem _navItemOlustur(TabItem tabitem) {
    final olusturulacakTab = TabItemData.tumTablar[tabitem];
    return BottomNavigationBarItem(
        icon: olusturulacakTab!.icon, label: olusturulacakTab.title);
  }
}
