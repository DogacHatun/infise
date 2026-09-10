// ignore_for_file: use_build_context_synchronously

import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/inrepo_screen/components/select_button.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/other_pages/completed_page.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%206/components/detail_widget.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%206/components/pdf_viewer.dart';
import 'package:infise_apps/screens/menu_screen/pages/account_details/components/detail_widget.dart';
import 'package:infise_apps/services/email_services/email_services.dart';
import 'package:infise_apps/services/exceptions.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/widgets/exception_dialog.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class ProcessPage6 extends StatefulWidget {
  final UserViewModel userViewModel;
  final InrepoPageListServices inrepoPageListServices;
  const ProcessPage6({
    super.key,
    required this.inrepoPageListServices,
    required this.userViewModel,
  });

  @override
  State<ProcessPage6> createState() => _ProcessPage6State();
}

class _ProcessPage6State extends State<ProcessPage6> {
  Future _addInrepo(
    context,
    Function ontap,
    UserViewModel userViewModel,
  ) async {
    try {
      List<String> sectors = widget.inrepoPageListServices.page4List
          .map((inRepoData) => inRepoData.value)
          .toList();
      List<String> shares = widget.inrepoPageListServices.page5List
          .map((inRepoData) => inRepoData.value)
          .toList();
      bool sonuc = await userViewModel.addInrepoDataToDB(
        userViewModel,
        InRepoFinalData(
            createdAt: "",
            inrepoUID: "",
            indicator: widget.inrepoPageListServices.page3List.value,
            sectors: sectors,
            shares: shares,
            selectedDay: widget.inrepoPageListServices.selectedData.value,
            dayPercent: widget.inrepoPageListServices.choosenday.toInt(),
            riskPercent: widget.inrepoPageListServices.choosenrisk.toInt()),
      );
      if (sonuc) {
        await EmailServices().mailsend(
            EmailServices().generatePDF(
                widget.inrepoPageListServices.page3List,
                widget.inrepoPageListServices.selectedData,
                widget.inrepoPageListServices.page4List,
                widget.inrepoPageListServices.page5List,
                widget.inrepoPageListServices.choosenday.toInt(),
                widget.inrepoPageListServices.choosenrisk.toInt(),
                widget.inrepoPageListServices.selectedTemplate),
            userViewModel.user!.email);
      }

      return sonuc;
    } on FirebaseAuthException catch (e) {
      debugPrint(e.code);
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.code),
            title: "Oturum Açma Hatası!",
          );
        },
      );
    } catch (e) {
      debugPrint(e.toString());
      showDialog(
        context: context,
        builder: (context) {
          return ExceptionDialog(
            errorText: Hatalar.goster(e.toString()),
            title: "Oturum Açma Hatası!",
          );
        },
      );
    }
  }

  List<String> newSymbols = [];
  @override
  void initState() {
    for (InRepoData symbol in widget.inrepoPageListServices.page5List) {
      if (symbol.value.contains(".IS")) {
        newSymbols.add(symbol.value.substring(0, symbol.value.length - 3));
      } else {
        newSymbols.add(symbol.value);
      }
    }

    widget.inrepoPageListServices.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    widget.userViewModel.addListener(() {
      if (mounted) {
        setState(() {});
      }
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.userViewModel.state == ViewState.busy) {
      return const CupertinoActivityIndicator();
    } else {
      return Scaffold(
          resizeToAvoidBottomInset: false,
          backgroundColor: Theme.of(context).colorScheme.background,
          body: SafeArea(
              child: SingleChildScrollView(
            child: Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "6/6",
                      style: TextStyle(
                        fontSize: 20,
                        fontFamily: "logofont",
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Align(
                    alignment: Alignment.center,
                    child: Text(
                      "confirm_your_report_informations".tr(),
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontFamily: "logofont",
                        fontSize: 22,
                      ),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  "${"report".tr()} 1",
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.secondary,
                    fontFamily: "logofont",
                    fontSize: 20,
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Divider(
                  color: Theme.of(context).colorScheme.secondary,
                  height: 1,
                ),
                const SizedBox(
                  height: 50,
                ),
                Column(
                  children: [
                    DetailWidget(
                      text2: widget.inrepoPageListServices.selectedData.value ==
                              'other'
                          ? '${"other".tr()}(${widget.inrepoPageListServices.otherDay} ${"day".tr()})'
                          : widget.inrepoPageListServices.selectedData.value
                              .tr(),
                      text: "expiry".tr(),
                    ),
                    DetailWidget(
                      text: "indicators".tr(),
                      text2: widget.inrepoPageListServices.page3List.value,
                    ),
                    DetailWidget2(
                      text: "sectors".tr(),
                      data: widget.inrepoPageListServices.page4List
                          .map((e) => e.value.tr())
                          .toList(),
                    ),
                    DetailWidget2(
                      text: "stocks".tr(),
                      data: newSymbols,
                    ),
                    DetailWidget(
                      text: "risk_range".tr(),
                      text2: widget.inrepoPageListServices.choosenrisk
                          .toInt()
                          .toString(),
                    ),
                    DetailWidget(
                      text: "day_range".tr(),
                      text2: widget.inrepoPageListServices.choosenday
                          .toInt()
                          .toString(),
                    ),
                    DetailWidget(
                      text: "gmail".tr(),
                      text2: widget.userViewModel.user!.email,
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(left: 10, top: 20, bottom: 15),
                      child: Align(
                          alignment: Alignment.bottomLeft,
                          child: Text(
                            "choose_your_template".tr(),
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 25,
                            ),
                          )),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        SelectButton(
                          
                          ontap: () {
                            widget.inrepoPageListServices
                                .setTemplate(InRepoData('default'));
                          },
                          text: "default".tr(),
                          icon: EvaIcons.star,
                          isSelected: widget.inrepoPageListServices
                                  .selectedTemplate.value ==
                              "default",
                          istemplate: true,
                        ),
                        SelectButton(
                          isExpiry: true,
                          iconText: "1",
                          ontap: () {
                            widget.inrepoPageListServices
                                .setTemplate(InRepoData('primary'));
                          },
                          text: "primary".tr(),
                          icon: Icons.add,
                          isSelected: widget.inrepoPageListServices
                                  .selectedTemplate.value ==
                              "primary",
                          istemplate: true,
                        ),
                        SelectButton(isExpiry: true,
                          iconText: "2",
                          ontap: () {
                            widget.inrepoPageListServices
                                .setTemplate(InRepoData('second'));
                          },
                          text: "second".tr(),
                          icon: Icons.add,
                          isSelected: widget.inrepoPageListServices
                                  .selectedTemplate.value ==
                              "second",
                          istemplate: true,
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Align(
                      alignment: Alignment.centerRight,
                      child: CupertinoButton(
                        padding: const EdgeInsets.only(right: 10),
                        onPressed: () {
                          InRepoData vade;
                          if (widget
                                  .inrepoPageListServices.selectedData.value ==
                              "other") {
                            vade = InRepoData(
                                "${widget.inrepoPageListServices.selectedData.value}(${widget.inrepoPageListServices.otherDay.toString()})");
                          } else {
                            vade = InRepoData(widget
                                .inrepoPageListServices.selectedData.value);
                          }
                          Navigator.of(context, rootNavigator: false).push(
                            CupertinoPageRoute(
                              builder: (context) => PdfViewerPage(
                                  file: EmailServices().generatePDF(
                                      widget.inrepoPageListServices.page3List,
                                      vade,
                                      widget.inrepoPageListServices.page4List,
                                      widget.inrepoPageListServices.page5List,
                                      widget.inrepoPageListServices.choosenday
                                          .toInt(),
                                      widget.inrepoPageListServices.choosenrisk
                                          .toInt(),
                                      widget.inrepoPageListServices
                                          .selectedTemplate)),
                              maintainState: true,
                            ),
                          );
                        },
                        child: Text(
                          "view_PDF".tr(),
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                              fontSize: 15),
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    CupertinoButton(
                        child: Container(
                          width: 300,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.primary,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            "confirm".tr(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Theme.of(context).colorScheme.secondary,
                              fontFamily: "logofont",
                            ),
                          ),
                        ),
                        onPressed: () async {
                          try {
                            var s = await _addInrepo(
                              context,
                              () {},
                              widget.userViewModel,
                            );
                            if (s) {
                              Navigator.of(context).push(
                                CupertinoPageRoute(
                                  builder: (context) => const CompletedPage(),
                                  maintainState: true,
                                ),
                              );
                            }
                          } catch (e) {
                            debugPrint('Error: $e');
                          }
                        }),
                    const SizedBox(
                      height: 50,
                    ),
                  ],
                ),
              ],
            ),
          )));
    }
  }
}
