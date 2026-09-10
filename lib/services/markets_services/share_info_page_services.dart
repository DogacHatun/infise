import 'package:flutter/cupertino.dart';

import '../../screens/markets_screen/components/info_page/intervals.dart';

class ShareInfoPageServices extends ChangeNotifier {
  Intervals choosenInterval = Intervals.daily;
 List<double> d1Data = [];
  List<double> w1data = [];
  List<double> m1Data = [];
  List<double> m3Data = [];
  List<double> y1Data = [];
  List<double> y5Data = [];
  List<double> showData = [];
  
  void setInterval(Intervals newEmail) {
    choosenInterval = newEmail;
    notifyListeners();
  }
  void setD1Data(List<double> data){
    d1Data = data;
    notifyListeners();
  }
  void setW1Data(List<double> data){
    w1data = data;
    notifyListeners();
  }
  void setM1Data(List<double> data){
    m1Data = data;
    notifyListeners();
  }
  void setM3Data(List<double> data){
    m3Data = data;
    notifyListeners();
  }
  void setY1Data(List<double> data){
    y1Data = data;
    notifyListeners();
  }
  void setY5Data(List<double> data){
    y5Data = data;
    notifyListeners();
  }void setShowData(List<double> data){
    showData = data;
    notifyListeners();
  }
  
 
  
}