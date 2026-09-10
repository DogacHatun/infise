import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/markets_screen/components/share_widget.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';

class MarketsPage extends StatefulWidget {
  final MarketsViewModel? marketsViewModel;
  const MarketsPage({super.key, required this.marketsViewModel});

  @override
  State<MarketsPage> createState() => _MarketsPageState();
}

class _MarketsPageState extends State<MarketsPage> {
  late List list;
  @override
  void initState() {
    list = widget.marketsViewModel!.marketsModel!.bist100data;
    list.sort((a, b) => b['percent'].compareTo(a['percent']));

    list = list.toList();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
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
                onPressed: () {},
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
                Padding(
                  padding: const EdgeInsets.only(left: 8, top: 8, bottom: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "stocks".tr(),
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontFamily: "logofont",
                          fontSize: 25),
                    ),
                  ),
                ),
                Column(
                  children: [
                    ...List.generate(
                      list.length,
                      (index) {
                        var data = list[index];

                        return ShareWidget(
                          riseOrFall: data['percent'] > 0,
                          marketsViewModel: widget.marketsViewModel!,
                          description: data['description'],
                          title: data['name'],
                          subtitle: data['short_name'],
                          rise: "",
                          price: data['price'],
                          percent: data['percent'],
                        );
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
