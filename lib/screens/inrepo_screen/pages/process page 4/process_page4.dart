import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/inrepo_screen/components/search_textfield.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%204/components/sector_button.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';

class ProcessPage4 extends StatefulWidget {
  final InrepoPageListServices inrepoPageListServices;
  final List<String> datalist;
  const ProcessPage4({
    super.key,
    required this.inrepoPageListServices,
    required this.datalist,
  });

  @override
  State<ProcessPage4> createState() => _ProcessPage4State();
}

class _ProcessPage4State extends State<ProcessPage4> {
  List<String> sectorlist = [];
  List<IconData> iconList = [
    EvaIcons.flash,
    Bootstrap.tools,
    EvaIcons.cube,
    EvaIcons.people,
    CupertinoIcons.bandage_fill,
    Bootstrap.graph_up,
    CupertinoIcons.home,
    CupertinoIcons.cart_fill,
    OctIcons.cpu_16
  ];
  List<Map<String, dynamic>> sectorMapList = [];
  void createSectorMapList() {
    for (int i = 0; i < sectorlist.length && i < iconList.length; i++) {
      String sectorName = sectorlist[i];
      IconData iconData = iconList[i];

      // Harita oluştur ve listeye ekle
      Map<String, dynamic> sectorMap = {
        'name': sectorName,
        'icon': iconData,
      };

      sectorMapList.add(sectorMap);
    }
  }

  @override
  void initState() {
    super.initState();

    sectorlist.addAll(widget.datalist);

    widget.inrepoPageListServices.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    createSectorMapList();
  }

  TextEditingController searchcontroller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final selectedData = widget.inrepoPageListServices.page4List;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Column(children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "4/6",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "logofont",
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 15,
          ),
          Text(
            "which_sector_will_you_follow".tr(),
            style: const TextStyle(
              fontSize: 20,
              fontFamily: "logofont",
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          SearchTfield(
            controller: searchcontroller,
            ontap: (a) {
              setState(() {
                sectorlist = widget.datalist
                    .where((item) =>
                        item.tr().toLowerCase().contains(a.toLowerCase()))
                    .toList();
              });
            },
          ),
          const SizedBox(
            height: 20,
          ),
          Divider(
            color: Theme.of(context).colorScheme.secondary,
            height: 1,
          ),
          if (sectorlist.isEmpty)
            Text(
              "there_were_no_results".tr(),
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontFamily: "logofont",
              ),
            ),
          Expanded(
            child: GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
              ),
              itemCount: sectorlist.length,
              itemBuilder: (context, index) {
                List<String> data = sectorlist;
                return SectorButton(
                  list: widget.inrepoPageListServices.page4List,
                  isSelected:
                      selectedData.any((dat) => dat.value == data[index]),
                  ontap: () {
                    widget.inrepoPageListServices.addData(data[index],
                        widget.inrepoPageListServices.page4List, false);
                  },
                  icon: iconList[index],
                  text: data[index].tr(),
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
