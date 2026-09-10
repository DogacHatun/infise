import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/screens/inrepo_screen/components/search_textfield.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%205/components/ExpansionTile.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';

class ProcessPage3 extends StatefulWidget {
  final InrepoPageListServices inrepoPageListServices;
  final List<Map<String, dynamic>> datalist;
  const ProcessPage3({
    super.key,
    required this.inrepoPageListServices,
    required this.datalist,
  });
  @override
  State<ProcessPage3> createState() => _ProcessPage3State();
}

class _ProcessPage3State extends State<ProcessPage3> {
  List<Map<String, dynamic>> indicatorList = [];
  @override
  void initState() {
    super.initState();

    indicatorList = widget.datalist;
    widget.inrepoPageListServices.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
  }

  TextEditingController searchcontroller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    final selectedData = widget.inrepoPageListServices.page3List;
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: Theme.of(context).colorScheme.background,
      body: SafeArea(
        child: Column(children: [
          const Align(
            alignment: Alignment.centerRight,
            child: Text(
              "3/6",
              style: TextStyle(
                fontSize: 20,
                fontFamily: "logofont",
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
           Text(
            "choose_the_indicator_you_want_to_use".tr(),
            style:const TextStyle(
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
                indicatorList = widget.datalist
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
          if (indicatorList.isEmpty)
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
              itemCount: indicatorList.length,
              itemBuilder: (context, index) {
                List<Map<String, dynamic>> data = indicatorList;
                return CustomExpansionTile(
                  information: data[index]['info'],
                  isSelected: selectedData.value ==
                 data[index]['name'],
                  
                  value: InRepoData(data[index]['name']),
                  title: data[index]['name'],
                  subtitle: "(${data[index]['short_name']})",
                  toggleCheckbox: (a) {
                    var b = widget.inrepoPageListServices.changeIndicator(
                        a);
                    return b;
                  },
                );
              },
            ),
          ),
        ]),
      ),
    );
  }
}
