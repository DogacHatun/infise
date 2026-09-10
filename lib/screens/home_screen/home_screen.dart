import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/home_screen/components/list_widget.dart';
import 'package:infise_apps/screens/home_screen/components/mosts_widget.dart';
import 'package:infise_apps/screens/markets_screen/components/info_page/intervals.dart';
import 'package:infise_apps/services/mosts_generator.dart';
import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/utils/constants/colors.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';

class HomePage extends StatefulWidget {
  final MarketsViewModel? marketsViewModel;
  const HomePage({super.key, required this.marketsViewModel});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  late IntervalServices intervalServices;
  MarketsModel? dataList;

  @override
  void initState() {
    intervalServices = IntervalServices();
    intervalServices.choosenInterval = Intervals.rise;
    intervalServices.addListener(() {
      setState(() {});
    });
    dataList = widget.marketsViewModel!.marketsModel;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var mostData = getMostDatas(intervalServices, dataList);
    return SafeArea(
      child: Scaffold(
        backgroundColor: Theme.of(context).colorScheme.background,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          centerTitle: true,
          title: Text(
            "In",
            style: TextStyle(
                color: Theme.of(context).colorScheme.secondary,
                fontFamily: "logofont"),
          ),
          leading: CupertinoButton(
              onPressed: () {},
              child: Icon(
                OctIcons.three_bars_16,
                color: Theme.of(context).colorScheme.secondary,
              )),
          actions: [
            CupertinoButton(
                onPressed: () {
                  // Navigator.push(
                  //   context,
                  //   CupertinoPageRoute(
                  //     builder: (context) {
                  //       return const NotificationsPage();
                  //     },
                  //   ),
                  // );
                },
                child: Icon(
                  CupertinoIcons.add,
                  color: Theme.of(context).colorScheme.secondary,
                )),
            CupertinoButton(
                onPressed: () {},
                child: Icon(
                  OctIcons.kebab_horizontal_16,
                  color: Theme.of(context).colorScheme.secondary,
                )),
          ],
        ),
        body: CupertinoScrollbar(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 10, top: 10, bottom: 10),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "my_lists".tr(),
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 25),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 10, top: 10, bottom: 10),
                      child: CupertinoButton(
                          child: Text(
                            "create_watch_list".tr(),
                            style: const TextStyle(
                                color: AppColors.primarycolor1,
                                fontFamily: "logofont"),
                          ),
                          onPressed: () {}),
                    )
                  ],
                ),
                const SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      ListWidget(
                        name: "List 1",
                        icon: "🧐",
                      ),
                      ListWidget(
                        icon: "😎",
                        name: "List 2",
                      ),
                      ListWidget(
                        name: "List 3",
                        icon: "🥵",
                      ),
                      ListWidget(
                        icon: "🤑",
                        name: "List 4",
                      ),
                      ListWidget(
                        name: "List 5",
                        icon: "😈",
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 10, bottom: 15),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "highlights_of_the_day".tr(),
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontFamily: "logofont",
                          fontSize: 25),
                    ),
                  ),
                ),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _createButton(Intervals.rise, intervalServices),
                      _createButton(Intervals.drop, intervalServices),
                      _createButton(Intervals.mosttraded, intervalServices),
                      _createButton(
                          Intervals.popularinInfise, intervalServices),
                    ],
                  ),
                ),
                Column(
                  children: List.generate(
                    mostData!.length,
                    (index) {
                      return MostsWidget(
                        marketsViewModel: widget.marketsViewModel!,
                        increase: mostData[index]['percent'].ceil() == 0
                            ? mostData[index]['percent'].toStringAsFixed(2)
                            : mostData[index]['percent'].toStringAsFixed(2),
                        description: mostData[index]['description'],
                        title: mostData[index]['name'],
                        subtitle: mostData[index]['short_name'],
                        rise: "",
                        price: mostData[index]['price'],
                        order: index + 1,
                        percent: mostData[index]['percent'],
                      );
                    },
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  CupertinoButton _createButton(
      Intervals tabitem, IntervalServices intervalServices) {
    final olusturulacakTab = ButtonItemData.tumTablar[tabitem];
    return CupertinoButton(
      pressedOpacity: 0.9,
      padding: const EdgeInsets.only(left: 5, right: 5, top: 5, bottom: 10),
      child: Container(
        width: 130,
        height: 30,
        decoration: BoxDecoration(
          border: Border.all(
            color: intervalServices.choosenInterval == tabitem
                ? Colors.transparent
                : AppColors.primarycolor1,
            width: 1.5,
          ),
          color: intervalServices.choosenInterval == tabitem
              ? AppColors.primarycolor1
              : Colors.transparent,
          borderRadius: BorderRadius.circular(7),
        ),
        child: Center(
          child: Text(
            olusturulacakTab!.title,
            style: TextStyle(
              color: intervalServices.choosenInterval == tabitem
                  ? CupertinoColors.white
                  : AppColors.primarycolor1,
              fontFamily: "logofont",
              fontSize: 13,
            ),
          ),
        ),
      ),
      onPressed: () {
        // Update the dataList based on the selected interval
        setState(() {
          dataList = widget.marketsViewModel!.marketsModel;
        });
        intervalServices.setInterval(tabitem);
      },
    );
  }
}
