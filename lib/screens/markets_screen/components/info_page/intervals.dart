import 'package:easy_localization/easy_localization.dart';

enum Intervals {
  daily,
  weekly,
  monthly,
  monthly3,
  yearly,
  yearly5,
  rise,
  drop,
  mosttraded,
  popularinInfise
}

class ButtonItemData {
  final String title;

  ButtonItemData({
    required this.title,
  });
  static Map<Intervals, ButtonItemData> tumTablar = {
    Intervals.daily: ButtonItemData(
      title: "1G",
    ),
    Intervals.weekly: ButtonItemData(
      title: "1H",
    ),
    Intervals.monthly: ButtonItemData(
      title: "1A",
    ),
    Intervals.monthly3: ButtonItemData(
      title: "3A",
    ),
    Intervals.yearly: ButtonItemData(
      title: "1Y",
    ),
    Intervals.yearly5: ButtonItemData(
      title: "5Y",
    ),
    Intervals.drop: ButtonItemData(
      title: "top_fallers".tr(),
    ),
    Intervals.rise: ButtonItemData(
      title: "top_earnes".tr(),
    ),
    Intervals.mosttraded: ButtonItemData(
      title: "most_traded".tr(),
    ),
    Intervals.popularinInfise: ButtonItemData(
      title: "popular_in_Infise".tr(),
    ),
  };
}
