import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/markets_screen/components/info_page/share_info_page.dart';
import 'package:infise_apps/services/markets_services/share_info_page_services.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';

class ShareWidget extends StatefulWidget {
  final String title;
  final String subtitle;
  final double price;
  final String rise;
  final double percent;
  final Image? image;
  final String description;
  final MarketsViewModel marketsViewModel;
  final bool riseOrFall;

  const ShareWidget(
      {super.key,
      required this.title,
      required this.subtitle,
      required this.price,
      required this.rise,
      required this.percent,
      this.image,
      required this.description,
      required this.marketsViewModel,
      required this.riseOrFall});

  @override
  State<ShareWidget> createState() => _ShareWidgetState();
}

class _ShareWidgetState extends State<ShareWidget> {
  late String truncatedTitle;
  late String newSymbol;
  late ShareInfoPageServices shareInfoPageServices;

  @override
  void initState() {
    shareInfoPageServices = ShareInfoPageServices();
    truncatedTitle = widget.title.length <= 17
        ? widget.title
        : '${widget.title.substring(0, 17)}...';
    if (widget.subtitle.contains(".IS")) {
      newSymbol = widget.subtitle.substring(0, widget.subtitle.length - 3);
    } else {
      newSymbol = widget.subtitle;
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Slidable(
      endActionPane: ActionPane(motion: const StretchMotion(), children: [
        SlidableAction(
          onPressed: (context) {},
          icon: EvaIcons.swap_outline,
          backgroundColor: Colors.blue.shade600,
        ),
        SlidableAction(
          onPressed: (context) {},
          icon: EvaIcons.bell_outline,
          backgroundColor: Colors.green,
        ),
        SlidableAction(
          onPressed: (context) {},
          icon: EvaIcons.trash,
          backgroundColor: Colors.red,
        )
      ]),
      child: CupertinoButton(
        pressedOpacity: 0.6,
        padding: EdgeInsets.zero,
        onPressed: () {
          Navigator.push(
            context,
            CupertinoPageRoute(
              builder: (context) {
                return ShareInfoPage(
                  riseOrFall: widget.riseOrFall,
                  shareInfoPageServices: shareInfoPageServices,
                  marketsViewModel: widget.marketsViewModel,
                  description: widget.description,
                  sharename: widget.title,
                  shareshortname: widget.subtitle,
                  rise: widget.rise,
                  price: widget.price.toStringAsFixed(3), percent: widget.percent,
                );
              },
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.only(left: 8, right: 10, top: 5),
                        child: CircleAvatar(
                          radius: 18,
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          child: Container(
                              child: widget.image ??
                                  Icon(
                                    EvaIcons.bar_chart,
                                    color: widget.riseOrFall
                                        ? CupertinoColors.activeGreen
                                        : CupertinoColors.systemRed,
                                  )),
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            truncatedTitle,
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontFamily: "logofont",
                                fontSize: 17),
                          ),
                          Text(
                            newSymbol,
                            style: TextStyle(
                                color: Theme.of(context).colorScheme.secondary,
                                fontFamily: "logofont",
                                fontSize: 15),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          widget.price.toStringAsFixed(3),
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 16),
                        ),
                        Text(
                          "${widget.rise.toString()} ${widget.riseOrFall ? "+" : ""}${widget.percent.toStringAsFixed(2)}%",
                          style: TextStyle(
                              color: widget.riseOrFall
                                  ? CupertinoColors.activeGreen
                                  : CupertinoColors.systemRed,
                              fontFamily: "logofont",
                              fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 5),
                child: Divider(
                  thickness: 0.5,
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
