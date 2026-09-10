// ignore_for_file: non_constant_identifier_names, unnecessary_getters_setters, unnecessary_null_comparison

import 'package:flutter/material.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/services/markets_services/markets_base.dart';
import 'package:infise_apps/services/markets_services/markets_repository.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';

enum MarketsViewState { idle, busy }

class MarketsViewModel with ChangeNotifier implements MarketsBase {
  MarketsViewState _state = MarketsViewState.idle;
  MarketsModel? _marketsModel;
  final MarketsRepository _marketsRepository = locator<MarketsRepository>();

  MarketsViewState get state => _state;
  MarketsModel? get marketsModel => _marketsModel;

  set state(MarketsViewState value) {
    _state = value;
    notifyListeners();
  }

  MarketsViewModel() {
    getData();
    notifyListeners();
  }

  @override
  Future<MarketsModel?> getData() async {
    try {
      state = MarketsViewState.busy;
      _marketsModel = await _marketsRepository.getData();
      return _marketsModel;
    } finally {
      state = MarketsViewState.idle;
    }
  }

  @override
  Future<List<double>> getStockData(
      String symbol, IntervalServices intervalServices) async {
    try {
      var data =
          await _marketsRepository.getStockData(symbol, intervalServices);

      debugPrint("done");
      return data;
    } finally {}
  }

  @override
  Future<Map<String, dynamic>> getPriceAndPercent(String shortName) async {
    try {
      state = MarketsViewState.busy;
      var data = await _marketsRepository.getPriceAndPercent(shortName);

      debugPrint("getting price done!");
      return data;
    } finally {
      state = MarketsViewState.idle;
    }
  }
}
