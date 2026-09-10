import 'package:flutter/material.dart';
import 'package:infise_apps/screens/markets_screen/components/info_page/intervals.dart';

class IntervalServices extends ChangeNotifier {
  Intervals choosenInterval = Intervals.daily;

  void setInterval(Intervals newData) {
    choosenInterval = newData;
    notifyListeners();
  }
}
