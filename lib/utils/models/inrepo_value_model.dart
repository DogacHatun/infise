class InRepoData {
  final String value;

  InRepoData(this.value);
  @override
  String toString() {
    return 'InRepoData(description: $value)';
  }
}

class InRepoFinalData {
  final String selectedDay;
  final String indicator;
  final List<dynamic> sectors;
  final List<dynamic> shares;
  final int riskPercent;
  final int dayPercent;
  final String inrepoUID;
  final String createdAt;

  InRepoFinalData(
      {required this.createdAt,
      required this.inrepoUID,
      required this.indicator,
      required this.sectors,
      required this.shares,
      required this.selectedDay,
      required this.dayPercent,
      required this.riskPercent});
  Map<String, dynamic> toMap() {
    return {
      "created_at": createdAt,
      "selectedDay": selectedDay,
      "indicator": indicator,
      "sectors": sectors,
      "shares": shares,
      "riskPercent": riskPercent,
      "dayPercent": dayPercent,
      "inrepoUID": inrepoUID
    };
  }

  @override
  String toString() =>
      "INFOS: $selectedDay ,$indicator,$sectors,$shares,$riskPercent,$dayPercent";

  InRepoFinalData.fromMap(Map<String, dynamic> map)
      : selectedDay = map['selectedDay'],
        indicator = map['indicator'],
        sectors = map['sectors'],
        shares = map['shares'],
        riskPercent = map['riskPercent'],
        inrepoUID = map['inrepoUID'],
        createdAt = map['created_at'],
        dayPercent = map['dayPercent'];
}
