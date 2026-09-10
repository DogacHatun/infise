// ignore_for_file: unrelated_type_equality_checks, non_constant_identifier_names

import 'package:infise_apps/services/firebase_services/user_repository.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/services/markets_services/fake_data_services.dart';
import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/services/markets_services/markets_base.dart';
import 'package:infise_apps/services/markets_services/markets_data_services.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';

class MarketsRepository implements MarketsBase {
  final MarketsDataServices _marketsDataService =
      locator<MarketsDataServices>();
  final FakeDataServices _fakeDataService = locator<FakeDataServices>();

  AppMode appMode = AppMode.release;

  @override
  Future<MarketsModel?> getData() async {
    if (AppMode == AppMode.debug) {
      return await _fakeDataService.getData();
    } else {
      return await _marketsDataService.getData();
    }
  }
  
  @override
  Future<List<double>> getStockData(
      String symbol, IntervalServices intervalServices) async{
   if (AppMode == AppMode.debug) {
      return await _fakeDataService.getStockData(symbol,intervalServices);
    } else {
      return await _marketsDataService.getStockData(symbol,intervalServices);
    }
  }
  
  @override
  Future<Map<String ,dynamic>> getPriceAndPercent(String shortName) async{
   if (AppMode == AppMode.debug) {
      return await _fakeDataService.getPriceAndPercent(shortName);
    } else {
      return await _marketsDataService.getPriceAndPercent(shortName);
    }
  }
}
