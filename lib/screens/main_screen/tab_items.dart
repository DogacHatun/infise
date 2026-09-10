import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';

enum TabItem { main, markets, inrepo, inchat, menu }

class TabItemData {
  final String title;
  final Widget icon;

  TabItemData({required this.title, required this.icon});
  static Map<TabItem, TabItemData> tumTablar = {
    TabItem.main: TabItemData(
        title: "",
        icon: const SizedBox(height: 12, child: Icon(OctIcons.home_16))),
    TabItem.inrepo: TabItemData(
        title: "",
        icon: const SizedBox(height: 12, child: Icon(OctIcons.hubot_16))),
    TabItem.markets: TabItemData(
        title: "",
        icon: const SizedBox(
            height: 12, child: Icon(EvaIcons.bar_chart_outline))),
    TabItem.inchat: TabItemData(
        title: "",
        icon: const SizedBox(
            height: 12, child: Icon(EvaIcons.message_circle_outline))),
    TabItem.menu: TabItemData(
        title: "",
        icon: const SizedBox(height: 12, child: Icon(OctIcons.person_16)))
  };
}
