// ignore_for_file: library_private_types_in_public_api, prefer_typing_uninitialized_variables, body_might_complete_normally_nullable

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:icons_plus/icons_plus.dart';
import 'package:infise_apps/screens/inrepo_screen/components/continue_button.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/other_pages/inrepo_screen.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%201/process_page1.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%202/process_page2.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%203/process_page3.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%204/process_page4.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%205/process_page5.dart';
import 'package:infise_apps/screens/inrepo_screen/pages/process%20page%206/process_page6.dart';
import 'package:infise_apps/services/inrepo%20services/inrepo_services.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/services/markets_services/markets_data_services.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';
import 'package:infise_apps/utils/models/view%20model/markets_view_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';
import 'package:infise_apps/utils/widgets/exception_dialog.dart';

class InrepoMainPage extends StatefulWidget {
  final MarketsViewModel marketsViewModel;
  final UserViewModel userViewModel;
  const InrepoMainPage(
      {super.key, required this.marketsViewModel, required this.userViewModel});

  @override
  _InrepoMainPageState createState() => _InrepoMainPageState();
}

late int _currentPageIndex;
final PageController _pageController = PageController();

class _InrepoMainPageState extends State<InrepoMainPage> {
  final MarketsDataServices marketsService = locator<MarketsDataServices>();
  late InrepoPageListServices inrepoPageListServices;
  MarketsModel? dataList;
  @override
  void initState() {
    _currentPageIndex = 0;
    inrepoPageListServices = InrepoPageListServices();
    dataList = widget.marketsViewModel.marketsModel;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: Stack(children: [
        PageView(
          controller: _pageController,
          physics: const NeverScrollableScrollPhysics(),
          children: [
            ProcessPage1(inrepoPageListServices: inrepoPageListServices),
            ProcessPage2(inrepoPageListServices: inrepoPageListServices),
            ProcessPage3(
              inrepoPageListServices: inrepoPageListServices,
              datalist: const [
                {
                  "name": "Prophet model",
                  "short_name": "pm",
                  "info":
                      "The Prophet Model is a forecasting model developed by Facebook, and it is a time series analysis tool that is particularly effective for working with irregular datasets."
                },
                {
                  "name": "Arima model",
                  "short_name": "arm",
                  "info":
                      "The ARIMA model is a statistical model used for time series analysis, and it addresses changes over time to predict future values."
                },
                {
                  "name": "LinearRegression model",
                  "short_name": "lrm",
                  "info":
                      "The Linear Regression model is a regression analysis that models the linear relationship between dependent and independent variables using the least squares method."
                },
              ],
            ),
            ProcessPage4(
              inrepoPageListServices: inrepoPageListServices,
              datalist: const [
                "energy_sector",
                "material_sector",
                "the_industry_sector",
                "public_services_sector",
                "health_sector",
                "financial_sector",
                "discretionary_expenditures_sector",
                "basic_consumption_sector",
                "information_technology_sector"
              ],
            ),
            ProcessPage5(
              inrepoPageListServices: inrepoPageListServices,
              datalist: dataList!.bist100data,
            ),
            ProcessPage6(
              inrepoPageListServices: inrepoPageListServices,
              userViewModel: widget.userViewModel,
            )
          ],
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 700,
          bottom: 0,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Visibility(
                visible: true,
                child: Padding(
                  padding: const EdgeInsets.only(left: 30, right: 30),
                  child: ContinueButton(
                    ontap: () {
                      if (_currentPageIndex == 0) {
                        goFirstPage(context, widget.marketsViewModel,
                            widget.userViewModel);
                      }
                      if (_currentPageIndex > 0) {
                        _pageController.previousPage(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                        );
                        setState(() {
                          _currentPageIndex--;
                        });
                      }
                    },
                    icon: EvaIcons.arrow_circle_left_outline,
                  ),
                ),
              ),
              Visibility(
                visible: _currentPageIndex != 5,
                child: ContinueButton(
                  ontap: () {
                    if (_currentPageIndex < 7) {
                      if (_currentPageIndex >= 1) {
                        var a = checkDatas(
                            context, inrepoPageListServices, _currentPageIndex);
                        if (!a) {
                          showDialog(
                            barrierDismissible: false,
                            context: context,
                            builder: (context) {
                              return ExceptionDialog(
                                errorText: inrepoPageListServices.errorText,
                                title: "Inrepo_error".tr(),
                              );
                            },
                          );
                        } else {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 200),
                            curve: Curves.easeInOut,
                          );
                          setState(() {
                            _currentPageIndex++;
                          });
                        }
                      } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                        );
                        setState(() {
                          _currentPageIndex++;
                        });
                      }
                    }
                  },
                  icon: EvaIcons.arrow_circle_right_outline,
                ),
              ),
            ],
          ),
        ),
      ]),
    );
  }
}

bool checkDatas(BuildContext context,
    InrepoPageListServices inrepoPageListServices, int pageindex) {
  if (pageindex >= 1) {
    if (inrepoPageListServices.choosenrisk == 0 ||
        inrepoPageListServices.choosenday == 0) {
      debugPrint(_currentPageIndex.toString());
      inrepoPageListServices.errorText = "range_values_​cannot_be_0".tr();
      return false;
    }
  }
  if (pageindex == 2) {
    if (inrepoPageListServices.page3List.value == "") {
      debugPrint(_currentPageIndex.toString());
      inrepoPageListServices.errorText =
          "indicator_selection_is_mandatory".tr();
      return false;
    } else {
      return true;
    }
  }
  if (pageindex == 3) {
    if (inrepoPageListServices.page4List.isEmpty ||
        inrepoPageListServices.page4List.length > 3) {
      debugPrint(_currentPageIndex.toString());
      inrepoPageListServices.errorText =
          "sector_selections_must_be_at_least_1_and_at_most_3".tr();
      return false;
    } else {
      return true;
    }
  }
  if (pageindex == 4) {
    if (inrepoPageListServices.page5List.isEmpty ||
        inrepoPageListServices.page5List.length > 3) {
      debugPrint(_currentPageIndex.toString());
      inrepoPageListServices.errorText =
          "stock_selections_must_be_at_least_1_and_at_most_3".tr();
      return false;
    } else {
      return true;
    }
  } else {
    return true;
  }
}

goFirstPage(BuildContext context, MarketsViewModel marketsViewModel,
    UserViewModel userViewModel) {
  Navigator.of(context, rootNavigator: false).pop(
    CupertinoPageRoute(
      builder: (context) => InRepoPage(
        userViewModel: userViewModel,
        marketsmodel: marketsViewModel,
      ),
      maintainState: true,
    ),
  );
}
