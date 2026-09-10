import 'dart:io';
import 'dart:typed_data';

import 'package:infise_apps/utils/models/inrepo_value_model.dart';

abstract class EmailBase {
  Future<Uint8List?> getStockChart(String symbol,String selectedDay,String selectedModel);
  Future<File> generatePDF(
      InRepoData data,
      InRepoData data2,
      List<InRepoData> data3,
      List<InRepoData> data4,
      int choosenDayP,
      int choosenRiskP,
      InRepoData selectedData) ;
  Future<void> mailsend(Future<File> pdf, String email);
  Future<Map<dynamic, dynamic>> getStockData();
  Future<Map<String, Map<String, dynamic>>> getPriceData();
  Future<Map<String, dynamic>> getStringDatas(String symbol);
  Future<Map<String, dynamic>> getStringDatas2(String symbol);

}
