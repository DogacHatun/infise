import 'package:infise_apps/screens/markets_screen/components/info_page/intervals.dart';
import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';

List<Map<String, dynamic>>? getMostDatas(
    IntervalServices intervals, MarketsModel? marketsViewModel) {
  var data = marketsViewModel!.bist100data;
  switch (intervals.choosenInterval) {
    case Intervals.rise:
      return getRiseData(data);
    case Intervals.drop:
      return getDropData(data);
    case Intervals.mosttraded:
      return getMostTradedData(data);
    case Intervals.popularinInfise:
      return getPopularInInfiseData(data);
    default:
      return getRiseData(data);
  }
}

List<Map<String, dynamic>> getRiseData(List<Map<String, dynamic>> list) {
  // Sort the bist100data based on the 'increase' field in descending order
  list.sort((a, b) => b['percent'].compareTo(a['percent']));

  // Take the top 5 items
  return list.take(5).toList();
}

List<Map<String, dynamic>> getDropData(List<Map<String, dynamic>> list) {
  list.sort((a, b) => a['percent'].compareTo(b['percent']));

  // Take the top 5 items
  return list.take(5).toList();
}

List<Map<String, dynamic>> getMostTradedData(List<Map<String, dynamic>> list) {
  return [
    {
      "name": "Pegasus Hava Taşımacılığı",
      "short_name": "PGSUS.IS",
      "percent": 0.97493,
      "price": 725.000,
      "description":
          "Pegasus Airlines is a company operating in the aviation sector, providing economical an comfortable flights"
    },
    {
      "name": "Koç Holding",
      "short_name": "KCHOL.IS",
      "percent": 0.12658,
      "price": 158.200,
      "description":
          "Koç Holding is one of Turkey's largest conglomerates, operating in various sectors. It holds a leading position in areas such as automative, energy and retail."
    },
    {
      "name": "Turkcell",
      "short_name": "TCELL.IS",
      "percent": -0.53846,
      "price": 64.650,
      "description":
          "Turkcell is a company operating in the telecommunications sector, offering mobile communication, internet, and digital services."
    },
    {
      "name": "Zorlu Enerji",
      "short_name": "ZOREN.IS",
      "percent": -1.59454,
      "price": 4.460,
      "description":
          "Zorlu Energy is a company operating in the energy sector with a focus on renewable energy sources."
    },
    {
      "name": "AG Anadolu Grup",
      "short_name": "AGHOL.IS",
      "percent": 1.72336,
      "price": 224.300,
      "description":
          "Anadolu Grup is a company.AG Anadolu Group is a company that operates in a wide range of industries."
    },
  ];
}

List<Map<String, dynamic>> getPopularInInfiseData(
    List<Map<String, dynamic>> list) {
  return [
    {
      "name": "Türk Hava Yolları",
      "short_name": "THYAO.IS",
      "percent": 0.49504950495049505,
      "price": 253.75,
      "description":
          "Turkish Airlines is a company operating in the aviation sector, providing air transportation services with an extensive flight network both domestically and internationally."
    },
    {
      "name": "SASA Polyester",
      "short_name": "SASA.IS",
      "percent": 7.76067,
      "price": 36.380,
      "description":
          "SASA Polyester is a company operating in the field of polyester production, specializing in the manufacturing of high-performance polyester products"
    },
    {
      "name": "Emlak Konut GYO",
      "short_name": "EKGYO.IS",
      "percent": 8.960,
      "price": 2.05012,
      "description":
          "Emlak Konut GYO is a company operating in the real estate sector. It manages a diverse portfolio in residential and commercial areas."
    },
    {
      "name": "Arçelik A.Ş.",
      "short_name": "ARCLK.IS",
      "percent": -0.30604,
      "price": 130.300,
      "description":
          "Arçelik is a company operating in the home appliances and electronics sector. It focuses on innovation and quality."
    },
    {
      "name": "Vestel Elektronik Sanayi ve Ticaret.",
      "short_name": "VESTL.IS",
      "percent": 1.19933,
      "price": 48.940,
      "description":
          "Vestel is a company operating in the electronics sector. It manufactures products such as televisions, home appliances, and other electronic devices."
    },
  ];
}
