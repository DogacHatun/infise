import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';

abstract class MarketsBase {
  Future<MarketsModel?> getData();
  Future<List<double>> getStockData(
      String symbol, IntervalServices intervalServices);
      Future<Map<String ,dynamic>> getPriceAndPercent(String shortName) ;
}
