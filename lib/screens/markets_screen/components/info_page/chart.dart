import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/markets_screen/components/info_page/intervals.dart';
import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/services/markets_services/share_info_page_services.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';
import 'package:syncfusion_flutter_charts/sparkcharts.dart';

class InfiseChart extends StatefulWidget {
  final ShareInfoPageServices shareInfoPageServices;
  final bool chartColor;
  final String shareshortname;
  final String sharename;
  final String price;
  final MarketsViewModel marketsViewModel;
  final IntervalServices intervalServices;
  final double percent;
  const InfiseChart({
    super.key,
    required this.shareInfoPageServices,
    required this.chartColor,
    required this.sharename,
    required this.price,
    required this.marketsViewModel,
    required this.shareshortname,
    required this.intervalServices,
    required this.percent,
  });

  @override
  State<InfiseChart> createState() => _InfiseChartState();
}

class _InfiseChartState extends State<InfiseChart> {
  late final Future myFuture;
  List<double>? data;
  List<double> getFlData(List<double> a, IntervalServices intervalServices) {
    switch (intervalServices.choosenInterval) {
      case Intervals.daily:
        return a;
      case Intervals.weekly:
        return a.sublist(((a.length - 7) < 0 ? 0 : (a.length - 7)));
      case Intervals.monthly:
        return a.sublist(((a.length - 30) < 0 ? 0 : (a.length - 30)));
      case Intervals.monthly3:
        return a.sublist(((a.length - 90) < 0 ? 0 : (a.length - 90)));
      case Intervals.yearly:
        return a.sublist(((a.length - 360) < 0 ? 0 : (a.length - 360)));
      case Intervals.yearly5:
        return a;
      default:
        return a;
    }
  }

  @override
  void initState() {
    myFuture = widget.marketsViewModel
        .getStockData(widget.shareshortname, widget.intervalServices);
    widget.intervalServices.addListener(() {
      setState(() {});
    });

    super.initState();
  }

  // Future<void> handleFlSpots(IntervalServices intervalService,
  //     MarketsViewModel marketsViewModel) async {
  //   debugPrint('fl');
  //   switch (widget.intervalServices.choosenInterval) {
  //     case Intervals.daily:
  //       if (widget.shareInfoPageServices.d1Data.isNotEmpty) {
  //         widget.shareInfoPageServices.showData =
  //             widget.shareInfoPageServices.d1Data;
  //       } else {
  //         var newData = await widget.marketsViewModel
  //             .getStockData(widget.shareshortname, intervalService);
  //         if (mounted) {
  //           setState(() {
  //             widget.shareInfoPageServices.showData = newData;
  //             widget.shareInfoPageServices.d1Data = newData;
  //           });
  //         }
  //       }
  //       break;
  //     case Intervals.weekly:
  //       debugPrint('azza');
  //       if (widget.shareInfoPageServices.w1data.isNotEmpty) {
  //         widget.shareInfoPageServices.showData =
  //             widget.shareInfoPageServices.w1data;
  //       } else {
  //         if (widget.shareInfoPageServices.y5Data.isNotEmpty) {
  //           int endIndex = widget.shareInfoPageServices.y5Data.length - 7;
  //           if (endIndex < 0) {
  //             endIndex = 0;
  //           }

  //           widget.shareInfoPageServices.w1data =
  //               widget.shareInfoPageServices.y5Data.sublist(endIndex);
  //         } else {
  //           var newData = await widget.marketsViewModel
  //               .getStockData(widget.shareshortname, intervalService);
  //           if (mounted) {
  //             setState(() {
  //               widget.shareInfoPageServices.showData = newData.sublist(
  //                   ((newData.length - 7) < 0 ? 0 : (newData.length - 7)));
  //               widget.shareInfoPageServices.w1data = newData.sublist(
  //                   ((newData.length - 7) < 0 ? 0 : (newData.length - 7)));
  //             });
  //           }
  //         }
  //       }
  //       break;
  //     case Intervals.monthly:
  //       if (widget.shareInfoPageServices.m1Data.isNotEmpty) {
  //         widget.shareInfoPageServices.showData =
  //             widget.shareInfoPageServices.m1Data;
  //       } else {
  //         var newData = await widget.marketsViewModel
  //             .getStockData(widget.shareshortname, intervalService);
  //         if (mounted) {
  //           setState(() {
  //             widget.shareInfoPageServices.showData = newData.sublist(
  //                 ((newData.length - 30) < 0 ? 0 : (newData.length - 30)));
  //             widget.shareInfoPageServices.m1Data = newData.sublist(
  //                 (((newData.length - 30) < 0 ? 0 : (newData.length - 30))));
  //           });
  //         }
  //       }
  //       break;
  //     case Intervals.monthly3:
  //       if (widget.shareInfoPageServices.m3Data.isNotEmpty) {
  //         widget.shareInfoPageServices.showData =
  //             widget.shareInfoPageServices.m3Data;
  //       } else {
  //         var newData = await widget.marketsViewModel
  //             .getStockData(widget.shareshortname, intervalService);
  //         if (mounted) {
  //           setState(() {
  //             widget.shareInfoPageServices.showData = newData.sublist(
  //                 (((newData.length - 90) < 0 ? 0 : (newData.length - 90))));
  //             widget.shareInfoPageServices.m3Data = newData.sublist(
  //                 (((newData.length - 90) < 0 ? 0 : (newData.length - 90))));
  //           });
  //         }
  //       }
  //       break;
  //     case Intervals.yearly:
  //       if (widget.shareInfoPageServices.y1Data.isNotEmpty) {
  //         widget.shareInfoPageServices.showData =
  //             widget.shareInfoPageServices.y1Data;
  //       } else {
  //         var newData = await widget.marketsViewModel
  //             .getStockData(widget.shareshortname, intervalService);
  //         if (mounted) {
  //           setState(() {
  //             widget.shareInfoPageServices.showData = newData.sublist(
  //                 (((newData.length - 360) < 0 ? 0 : (newData.length - 360))));
  //             widget.shareInfoPageServices.y1Data = newData.sublist(
  //                 (((newData.length - 360) < 0 ? 0 : (newData.length - 360))));
  //           });
  //         }
  //       }
  //       break;
  //     case Intervals.yearly5:
  //       if (widget.shareInfoPageServices.y5Data.isNotEmpty) {
  //         widget.shareInfoPageServices.showData =
  //             widget.shareInfoPageServices.y5Data;
  //       } else {
  //         var newData = await widget.marketsViewModel
  //             .getStockData(widget.shareshortname, intervalService);
  //         if (mounted) {
  //           setState(() {
  //             widget.shareInfoPageServices.showData = newData;
  //             widget.shareInfoPageServices.y5Data = newData;
  //           });
  //         }
  //       }
  //       break;
  //     default:
  //       widget.shareInfoPageServices.showData = [];
  //       break;
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.only(
            bottomLeft: Radius.circular(10), bottomRight: Radius.circular(10)),
        color: Theme.of(context).colorScheme.primary,
      ),
      child: SizedBox(
        width: double.infinity,
        height: 450,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor: Theme.of(context).colorScheme.secondary,
                    child: Icon(
                      EvaIcons.bar_chart,
                      color: widget.chartColor
                          ? CupertinoColors.activeGreen
                          : CupertinoColors.systemRed,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.sharename,
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontFamily: "logofont",
                            fontSize: 16),
                      ),
                      Row(
                        children: [
                          Text(
                            widget.price.toString(),
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontFamily: "logofont",
                                fontSize: 15),
                          ),
                          Icon(
                            widget.chartColor
                                ? EvaIcons.arrow_up
                                : EvaIcons.arrow_down,
                            color:
                                widget.chartColor ? Colors.green : Colors.red,
                          ),
                          Text(
                            "%${widget.percent.toStringAsFixed(5)}",
                            style: TextStyle(
                                color: widget.chartColor
                                    ? Colors.green
                                    : Colors.red,
                                fontFamily: "logofont",
                                fontSize: 15),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            FutureBuilder(
              future: myFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Placeholder(
                      color: Colors.transparent,
                      fallbackHeight: 270,
                    ),
                  );
                } else if (snapshot.hasError) {
                  return Center(
                    child: Text('An error occurred: ${snapshot.error}'),
                  );
                } else {
                  data = widget.shareInfoPageServices.showData;

                  return buildChart(snapshot.data);
                }
              },
            ),
            const SizedBox(
              height: 30,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment:
                    MainAxisAlignment.end, // Align the content at the bottom
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _createButton(Intervals.daily, widget.intervalServices),
                      _createButton(Intervals.weekly, widget.intervalServices),
                      _createButton(Intervals.monthly, widget.intervalServices),
                      _createButton(
                          Intervals.monthly3, widget.intervalServices),
                      _createButton(Intervals.yearly, widget.intervalServices),
                      _createButton(Intervals.yearly5, widget.intervalServices),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildChart(List<double> a) {
    if (data != null) {
      return Expanded(
        flex: 2,
        child: SizedBox(
          height: 300,
          width: double.infinity,
          child: SfSparkLineChart(
            axisLineColor: Colors.transparent,
            data: getFlData(a, widget.intervalServices),
            axisLineWidth: 2,
            labelStyle: const TextStyle(fontFamily: "logofont"),
            color: widget.chartColor ? Colors.green : Colors.red,
            trackball: const SparkChartTrackball(
                width: 1,
                color: Colors.grey,
                activationMode: SparkChartActivationMode.tap),
          ),
        ),
      );
    } else {
      return const Center(
        child: Placeholder(
          color: Colors.transparent,
          fallbackHeight: 270,
        ),
      );
    }
  }
}

CupertinoButton _createButton(
    Intervals tabitem, IntervalServices intervalServices) {
  final olusturulacakTab = ButtonItemData.tumTablar[tabitem];
  return CupertinoButton(
    pressedOpacity: 0.8,
    child: Container(
      width: 36,
      decoration: BoxDecoration(
          color: intervalServices.choosenInterval == tabitem
              ? Colors.white
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10)),
      child: Center(
        child: Text(
          olusturulacakTab!.title,
          style: TextStyle(
              color: intervalServices.choosenInterval == tabitem
                  ? CupertinoColors.black
                  : CupertinoColors.white,
              fontFamily: "logofont",
              fontSize: 15),
        ),
      ),
    ),
    onPressed: () {
      if (intervalServices.choosenInterval == tabitem) {
        debugPrint('az');
      } else {
        intervalServices.setInterval(tabitem);
      }
    },
  );
}
