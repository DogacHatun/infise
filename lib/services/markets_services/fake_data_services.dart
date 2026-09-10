// ignore_for_file: body_might_complete_normally_nullable

import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/services/markets_services/markets_base.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';

class FakeDataServices implements MarketsBase {
  @override
  Future<MarketsModel?> getData() async {
    return null;
  }

  @override
  Future<List<double>> getStockData(
      String symbol, IntervalServices intervalServices) {
    return Future.value([]);
  }
  
  @override
  Future<Map<String ,dynamic>> getPriceAndPercent(String shortName) {
    return Future.value({});
  }
}
