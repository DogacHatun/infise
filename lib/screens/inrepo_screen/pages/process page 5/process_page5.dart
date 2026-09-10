import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/inrepo_screen/components/search_textfield.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%205/components/ExpansionTile.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';

class ProcessPage5 extends StatefulWidget {
  final InrepoPageListServices inrepoPageListServices;
  final List<Map<String, dynamic>> datalist;
  const ProcessPage5({
    super.key,
    required this.inrepoPageListServices,
    required this.datalist,
  });

  @override
  State<ProcessPage5> createState() => _ProcessPage5State();
}

class _ProcessPage5State extends State<ProcessPage5> {
  late List<Map<String, dynamic>> shareList;
  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    shareList = widget.datalist;
    widget.inrepoPageListServices.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Column(children: [
          const Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(
                "5/6",
                style: TextStyle(
                  fontSize: 20,
                  fontFamily: "logofont",
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 5,
          ),
          Text(
            "please_select_stock".tr(),
            style: const TextStyle(
              fontSize: 20,
              fontFamily: "logofont",
            ),
          ),
          const SizedBox(
            height: 20,
          ),
          SearchTfield(
            controller: searchController,
            ontap: (a) {
              setState(() {
                shareList = widget.datalist
                    .where((item) => item['short_name']
                        .toString()
                        .toLowerCase()
                        .contains(a.toLowerCase()))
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
          if (shareList.isEmpty)
            Text(
              "there_were_no_results".tr(),
              style: const TextStyle(
                fontSize: 20,
                color: Colors.white,
                fontFamily: "logofont",
              ),
            ),
          Expanded(
            child: ListView.builder(
              itemCount: shareList.length,
              itemBuilder: (context, index) {
                List<Map<String, dynamic>> data = shareList;
                late String newSymbol;

                if (data[index]['short_name'].contains(".IS")) {
                  newSymbol = data[index]['short_name']
                      .substring(0, data[index]['short_name'].length - 3);
                } else {
                  newSymbol = data[index]['short_name'];
                }

                return CustomExpansionTile(
                  isSelected: widget.inrepoPageListServices.page5List
                      .any((dat) => dat.value == data[index]['short_name']),
                  toggleCheckbox: (a) {
                    var b = widget.inrepoPageListServices.addData(a.value,
                        widget.inrepoPageListServices.page5List, false);
                    return b;
                  },
                  value: InRepoData(data[index]['short_name']),
                  title: data[index]['name'],
                  subtitle: newSymbol,
                  information: data[index]['description'],
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
