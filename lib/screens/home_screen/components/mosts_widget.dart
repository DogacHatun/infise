import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/markets_screen/components/info_page/share_info_page.dart';
import 'package:infise_apps/services/markets_services/share_info_page_services.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';

class MostsWidget extends StatefulWidget {
  final String title;
  final String subtitle;
  final double price;
  final String rise;
  final double percent;
  final int order;
  final String increase;
  final String description;
  final MarketsViewModel marketsViewModel;
  const MostsWidget({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.rise,
    required this.percent,
    required this.order,
    required this.increase,
    required this.description,
    required this.marketsViewModel,
  });

  @override
  State<MostsWidget> createState() => _MostsWidgetState();
}

class _MostsWidgetState extends State<MostsWidget> {
  late String newSymbol;
  checkIs() {
    if (widget.subtitle.contains(".IS")) {
      newSymbol = widget.subtitle.substring(0, widget.subtitle.length - 3);
    } else {
      newSymbol = widget.subtitle;
    }
  }

  @override
  void initState() {
    checkIs();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    checkIs();
    String truncatedTitle = widget.title.length <= 17
        ? widget.title
        : '${widget.title.substring(0, 17)}...';
    return CupertinoButton(
      pressedOpacity: 0.7,
      padding: EdgeInsets.zero,
      onPressed: () {
        Navigator.push(
          context,
          CupertinoPageRoute(
            builder: (context) {
              return ShareInfoPage(
                percent: widget.percent,
                riseOrFall: !widget.increase.contains('-'),
                shareInfoPageServices: ShareInfoPageServices(),
                marketsViewModel: widget.marketsViewModel,
                description: widget.description,
                sharename: widget.title,
                shareshortname: widget.subtitle,
                rise: widget.rise,
                price: widget.price.toStringAsFixed(3),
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
                      padding: const EdgeInsets.only(
                        left: 5,
                      ),
                      child: Text(
                        widget.order.toString(),
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.secondary,
                            fontFamily: "logofont",
                            fontSize: 45),
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 20, right: 10, top: 5),
                      child: CircleAvatar(
                          radius: 20,
                          backgroundColor:
                              Theme.of(context).colorScheme.primary,
                          child: Icon(EvaIcons.bar_chart,
                              color: widget.increase.contains('-')
                                  ? CupertinoColors.systemRed
                                  : CupertinoColors.activeGreen)),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          truncatedTitle,
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 19),
                        ),
                        Text(
                          newSymbol,
                          style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 17),
                        ),
                      ],
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        "${widget.increase.contains('-') ? "" : "+"}${widget.increase}%",
                        style: TextStyle(
                            color: widget.increase.contains('-')
                                ? CupertinoColors.systemRed
                                : CupertinoColors.activeGreen,
                            fontFamily: "logofont",
                            fontSize: 24),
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
    );
  }
}
