import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/markets_screen/components/info_page/chart.dart';
import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/services/markets_services/share_info_page_services.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';

class ShareInfoPage extends StatefulWidget {
  final String sharename;
  final String shareshortname;
  final String price;
  final String rise;
  final String description;
  final bool riseOrFall;
  final MarketsViewModel marketsViewModel;
  final double percent;
  final ShareInfoPageServices shareInfoPageServices;
  const ShareInfoPage({
    super.key,
    required this.sharename,
    required this.shareshortname,
    required this.price,
    required this.rise,
    required this.description,
    required this.marketsViewModel,
    required this.shareInfoPageServices,
    required this.riseOrFall,
    required this.percent,
  });

  @override
  State<ShareInfoPage> createState() => _ShareInfoPageState();
}

class _ShareInfoPageState extends State<ShareInfoPage> {
  late String newSymbol;
  late final IntervalServices intervalServices;

  @override
  void initState() {
    intervalServices = IntervalServices();
    if (widget.shareshortname.contains(".IS")) {
      newSymbol =
          widget.shareshortname.substring(0, widget.shareshortname.length - 3);
    } else {
      newSymbol = widget.shareshortname;
    }
    intervalServices.addListener(() {
      debugPrint(intervalServices.choosenInterval.name);
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          newSymbol,
          style: TextStyle(
              color: Theme.of(context).colorScheme.secondary,
              fontFamily: "logofont",
              fontSize: 18),
        ),
        leading: CupertinoButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Icon(
              Icons.arrow_back_sharp,
              color: Theme.of(context).colorScheme.secondary,
            )),
        actions: [
          CupertinoButton(
              onPressed: () {},
              child: Icon(
                Icons.save_alt_outlined,
                color: Theme.of(context).colorScheme.secondary,
              )),
          CupertinoButton(
              onPressed: () {},
              child: Icon(
                Icons.ios_share_outlined,
                color: Theme.of(context).colorScheme.secondary,
              )),
          CupertinoButton(
              onPressed: () {},
              child: Icon(
                Icons.add,
                color: Theme.of(context).colorScheme.secondary,
              )),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            InfiseChart(
              percent: widget.percent,
              intervalServices: intervalServices,
              marketsViewModel: widget.marketsViewModel,
              shareshortname: widget.shareshortname,
              chartColor: widget.riseOrFall,
              price: widget.price.toString(),
              shareInfoPageServices: widget.shareInfoPageServices,
              sharename: widget.sharename,
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 7),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "about".tr(),
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontFamily: "logofont",
                      fontSize: 21),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.only(left: 10, top: 7, bottom: 10),
              child: Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  widget.description,
                  style: TextStyle(
                      color: Theme.of(context).colorScheme.secondary,
                      fontFamily: "logofont",
                      fontSize: 15),
                ),
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10, top: 7),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text(
                      "statistics".tr(),
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontFamily: "logofont",
                          fontSize: 21),
                    ),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _createInfoColumn("opening".tr(), context, "250.18"),
                        _createInfoColumn("highest".tr(), context, "255.89"),
                        _createInfoColumn("52_weeks_high".tr(), context, ""),
                        _createInfoColumn("average_volume".tr(), context, ""),
                      ],
                    ),
                    const SizedBox(
                      width: 90,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _createInfoColumn(
                            "previous_closing".tr(), context, "248.85"),
                        _createInfoColumn("lowest".tr(), context, "240.12"),
                        _createInfoColumn(
                            "52_weeks_lowest".tr(), context, "115.90"),
                        _createInfoColumn("market_value".tr(), context, ""),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 30, bottom: 10, left: 10),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: CupertinoButton.filled(
                        child: Text(
                          "ask_inchat".tr(),
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 20),
                        ),
                        onPressed: () {}),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}

bool checkChartColor(List<double> datas) {
  var checkDatas = datas.sublist(datas.length - 2);
  if (checkDatas.last < 0) {
    checkDatas.last = 0;
  }
  if (checkDatas[0] < checkDatas[1]) {
    return true;
  } else {
    return false;
  }
}

Column _createInfoColumn(String title, BuildContext context, String value) {
  return Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.only(left: 10, top: 13),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            title,
            style: TextStyle(
                color: Theme.of(context).colorScheme.secondary,
                fontFamily: "logofont",
                fontSize: 14),
          ),
        ),
      ),
      Padding(
        padding: const EdgeInsets.only(left: 10, top: 3),
        child: Align(
          alignment: Alignment.centerLeft,
          child: Text(
            "\$$value",
            style: TextStyle(
                color: Theme.of(context).colorScheme.secondary,
                fontFamily: "logofont",
                fontSize: 13),
          ),
        ),
      ),
    ],
  );
}
