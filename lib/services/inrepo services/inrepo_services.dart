import 'package:flutter/cupertino.dart';

import 'package:infise_apps/utils/models/inrepo_value_model.dart';

class InrepoPageListServices extends ChangeNotifier {
  String errorText = "";
  InRepoData selectedTemplate = InRepoData("default");
  InRepoData selectedData = InRepoData("daily");
  int otherDay = 0;
  final List<InRepoData> _page4List = [];
  final List<InRepoData> _page5List = [];
  InRepoData _selectedIndicatorProvider = InRepoData("");
  double choosenday = 0;
  double choosenrisk = 0;
  InRepoData get page3List => _selectedIndicatorProvider;
  List<InRepoData> get page4List => _page4List;
  List<InRepoData> get page5List => _page5List;

  void changeOtherP1(int data2) {
    otherDay = data2;
    notifyListeners();
  }

  void setTemplate(InRepoData data) {
    selectedTemplate = data;
    notifyListeners();
  }

  void changeDayP1(InRepoData data2) {
    selectedData = data2;
    notifyListeners();
  }

  void changeDay(double data2) {
    choosenday = data2;
    notifyListeners();
  }

  bool changeIndicator(InRepoData data3) {
    try {
      _selectedIndicatorProvider = data3;
      notifyListeners();
      return true;
    } catch (e) {
      notifyListeners();
      return false;
    }
  }

  void changeRisk(double data) {
    choosenrisk = data;
    notifyListeners();
  }

  bool addData(String a, List<InRepoData> pagelist, bool isIndicator) {
    InRepoData data = InRepoData(a);
    if (isIndicator) {
      if (pagelist.any((element) => element.value == data.value)) {
        removeData(a, pagelist);
        debugPrint(pagelist.toString());
        notifyListeners();

        return true;
      } else if (pagelist.isEmpty) {
        pagelist.add(data);
        debugPrint(pagelist.toString());
        notifyListeners();

        return true;
      } else {
        notifyListeners();

        return false;
      }
    } else {
      if (pagelist.any((element) => element.value == data.value)) {
        removeData(a, pagelist);
        debugPrint(pagelist.toString());
        notifyListeners();

        return true;
      } else if (pagelist.length <= 2) {
        pagelist.add(data);
        debugPrint(pagelist.toString());
        notifyListeners();

        return true;
      } else {
        notifyListeners();

        return false;
      }
    }
  }

  void removeData(String a, List<InRepoData> pagelist) {
    pagelist.removeWhere((element) => element.value == a);
  }
}
