// ignore_for_file: body_might_complete_normally_nullable, unrelated_type_equality_checks

import 'dart:convert';
import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:mailer/mailer.dart';
import 'package:mailer/smtp_server/gmail.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:http/http.dart' as http;
import 'package:infise_apps/services/email_services/email_base.dart';

class EmailServices extends EmailBase {
  final apiUrl = 'http://192.168.1.107:5000';

  @override
  Future<Map<String, dynamic>> getStringDatas(String symbol) async {
    String newSymbol = "";
    if (symbol.contains(".IS")) {
      newSymbol = symbol.substring(0, symbol.length - 3);
    } else {
      symbol = newSymbol;
    }
    String apiURL = '$apiUrl/get_string1?sy=$newSymbol';

    try {
      var response = await http.get(Uri.parse(apiURL));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = json.decode(response.body);

        return data;
      } else {
        // Handle error response
        debugPrint("Failed to fetch data. Status code: ${response.statusCode}");
        return {}; // or throw an exception
      }
    } catch (e) {
      // Handle any other exceptions
      debugPrint("Exception while fetching data: $e");
      return {}; // or throw an exception
    }
  }

  @override
  Future<Map<String, dynamic>> getStringDatas2(String symbol) async {
    String newSymbol = "";
    if (symbol.contains(".IS")) {
      newSymbol = symbol.substring(0, symbol.length - 3);
    } else {
      symbol = newSymbol;
    }
    String apiURL = '$apiUrl/get_string2';

    try {
      var response = await http.get(Uri.parse(apiURL));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = json.decode(response.body);

        return data;
      } else {
        // Handle error response
        debugPrint("Failed to fetch data. Status code: ${response.statusCode}");
        return {}; // or throw an exception
      }
    } catch (e) {
      // Handle any other exceptions
      debugPrint("Exception while fetching data: $e");
      return {}; // or throw an exception
    }
  }

  @override
  Future<Map<String, Map<String, dynamic>>> getPriceData() async {
    Map<String, Map<String, dynamic>> priceMap = {};

    String apiURL = '$apiUrl/getprice';

    try {
      var response = await http.get(Uri.parse(apiURL));

      if (response.statusCode == 200) {
        Map<String, dynamic> data = json.decode(response.body);

        data.forEach((key, value) {
          if (!value.containsKey("error")) {
            // Construct the inner map with "price" and "change" keys
            Map<String, dynamic> innerMap = {
              "price": value["price"]?.toDouble() ?? "null",
              "change": value["change"] ?? "null",
            };

            // Add the inner map to the outer map
            priceMap[key] = innerMap;
          } else {
            Map<String, dynamic> innerMap = {
              "price": 123123,
              "change": 123123,
            };
            priceMap[key] = innerMap;
          }
        });

        return priceMap;
      } else {
        // Handle error response
        debugPrint("Failed to fetch data. Status code: ${response.statusCode}");
        return {}; // or throw an exception
      }
    } catch (e) {
      // Handle any other exceptions
      debugPrint("Exception while fetching data: $e");
      return {}; // or throw an exception
    }
  }

  @override
  Future<Uint8List?> getStockChart(
      String symbol, String selectedDay, String selectedModel) async {
    // var day2 = day == 0 ? 30 : day * 30;
    String data = "";
    if (selectedModel == "Prophet model") {
      data = "model-1";
    } else if (selectedModel == 'Arima model') {
      data = "model-2";
    } else {
      data = "model-3";
    }
    String apiURL = '$apiUrl/stock_chart?sy=$symbol&sd=$selectedDay&sm=$data';
    // ?sy=AAPL&sd=1&sm=model-1
    try {
      var response = await http.get(Uri.parse(apiURL));
      if (response.statusCode == 200) {
        List<int> chartBytes = response.bodyBytes;
        Uint8List chartUint8List = Uint8List.fromList(chartBytes);
        return chartUint8List;
      }
    } catch (e) {
      debugPrint("Apiye ulaşmakta sorun yaşandı.");
      return null;
    }
  }

  @override
  Future<File> generatePDF(
      InRepoData data,
      InRepoData data2,
      List<InRepoData> data3,
      List<InRepoData> data4,
      int choosenDayP,
      int choosenRiskP,
      InRepoData selectedData) async {
    Map<String, dynamic> priceDatas = await getPriceData();
    List<pw.Widget>? images = [];
    List<pw.Widget>? newsStrings = [];
    String selectedSectors =
        data3.map((item) => item.value.tr()).toList().join(', ');
    List sselectedShares = [];
    for (InRepoData a in data4) {
      if (a.value.contains(".IS")) {
        sselectedShares.add(a.value.substring(0, a.value.length - 3));
      } else {
        sselectedShares.add(a.value);
      }
    }
    String selectedShares =
        sselectedShares.map((item) => item).toList().join(', ');

    final font = await rootBundle.load("assets/fonts/MavenPro-SemiBold.ttf");
    final ttf = pw.Font.ttf(font);

    pw.TextStyle textStyle3() {
      return pw.TextStyle(
        color: PdfColors.black,
        fontSize: 12,
        font: ttf,
      );
    }

    pw.TextStyle textStyle5() {
      return pw.TextStyle(
        decoration: pw.TextDecoration.underline,
        color: PdfColors.black,
        fontWeight: pw.FontWeight.bold,
        fontSize: 14,
        font: ttf,
      );
    }

    pw.TextStyle title1() {
      return pw.TextStyle(
        color: PdfColors.black,
        fontSize: 23,
        font: ttf,
      );
    }

    pw.TextStyle title2() {
      return pw.TextStyle(
        color: PdfColors.deepOrange300,
        fontSize: 14,
        font: ttf,
      );
    }

    pw.TextStyle textStyle2() {
      return pw.TextStyle(
        color: PdfColors.black,
        fontSize: 11,
        font: ttf,
      );
    }

    pw.TextStyle textStyle4() {
      return pw.TextStyle(
          color: PdfColors.deepOrange300,
          fontSize: 14,
          font: ttf,
          fontWeight: pw.FontWeight.bold);
    }

    pw.TextStyle textStyle6() {
      return pw.TextStyle(
          color: PdfColors.deepOrange300,
          fontSize: 19,
          font: ttf,
          fontWeight: pw.FontWeight.bold);
    }

    pw.Widget spaceDivider(double height) {
      return pw.SizedBox(height: height);
    }

    pw.Widget cornertext(
      String s,
      pw.TextStyle textStyle3,
    ) {
      return pw.Container(
          padding: const pw.EdgeInsets.only(left: 30),
          width: 160,
          height: 85,
          child: pw.Text(s, style: textStyle3));
    }

    for (var symbol in data4) {
      // Assuming getStockChart returns Uint8List for the given symbol
      String model;
      if (0 < choosenDayP && choosenDayP <= 2) {
        model = "0";
      } else if (2 < choosenDayP && choosenDayP <= 4) {
        model = "1";
      } else if (4 < choosenDayP && choosenDayP <= 6) {
        model = "2";
      } else if (6 < choosenDayP && choosenDayP <= 8) {
        model = "3";
      } else {
        model = "4";
      }
      Uint8List? pngBytes =
          await getStockChart(symbol.value, model, data.value);
      if (pngBytes == null) {
        debugPrint("Apiye ulaşılamadı");
      } else {
        final image = pw.MemoryImage(pngBytes);
        images.add(pw.Image(image));
      }
    }
    getMap(String stock) {
      if (stock == "THYAO") {
        return {
          "News 1":
              "THY/Bolat: THY’nin 10 yılda Türkiye ekonomisine katkısı 1.1 trilyon doları bulacak - NBE",
          "News 2":
              "Avrupa'da Aralık ayında en fazla uçuş gerçekleştiren 3. havayolu şirketi THY olurken, Pegasus ise Avrupa’da en fazla uçuş gerçekleştiren 20 havayolu şirketi arasında yer aldı-SHGM",
          "News 3":
              "SunExpress, seyahat endüstrisinin dünyadaki en önemli buluşma noktalarından biri olan ITB Berlin Fuarı'na özel uçuş düzenliyor - Basın Açıklaması",
          "Sentiment Score": "73.05"
        };
      } else if (stock == "ZOREN") {
        return {
          "News 1":
              "Zorlu Enerji: Zorlu Jeotermal, Lydia Yenilenebilir Enerji'nin Ağrı İli, Diyadin İlçesi'nde bulunan jeotermal sahaya ilişkin işletme ruhsatını 850.000 USD + KDV bedel ile satın alacak.",
          "News 2":
              "Zorlu Jeotermal Enerji, Kuyucak ve Nazilli jeotermal sahalarına ilişkin, 30 yıl süre ile geçerli olmak üzere Jeotermal Kaynak İşletme Ruhsatları aldı.",
          "News 3":
              "Zorlu Jeotermal Enerji Elektrik tarafından yapılması planlanan Alaşehir Jeotermal Enerji Santraline Yardımcı Kaynak Faz-2 GES projesi ile ilgili raporu görüşe açıldı.",
          "Sentiment Score": "64.26"
        };
      } else {
        return {
          "News 1":
              "KAP: [AKTİF AKTVK BRKVY DZYMK EKTVK EMVAR FBBNK QNBFB TMKS TRKSH ULUFA YKBNK ZKBVR ZOREN ] MERKEZİ KAYIT KURULUŞU A.Ş. Debt Instruments, Investment Funds and Warrant Redemption/Coupon/Yield/Cash Settlement Payment Transactions",
          "News 2":
              "COVER: ZOREN [ ] ZORLU ENERJİ ELEKTRİK ÜRETİM A.Ş. Notification Regarding Capital Market Instrument Transactions Other Than Shares (Involving Interest)",
          "News 3":
              "KAP: [AGROT AGYO ALBRK ANHYT AVOD BEGYO BINHO BSOKE CEMAS CEOEM CWENE DGNMO DOHOL EREGL FENER GEREL GOLTS GRNYO GSRAY HDFGS HLGYO IHLGM IHYAY ISBTR ISCTR KLMSN KTLEV MARTI MEDTR MERKO METRO NTHOL ODAS OZKGY PARSN PEGYO PENGD PETKM PRZMA PSGYO QNBFB",
          "Sentiment Score": "96.05"
        };
      }
    }

    List<Map<String, dynamic>> getMap2(String stock) {
      if (stock == "THYAO") {
        return [
          {
            "data": {
              "Satışlar": {
                "2023/9": "358.781.0",
                "2022/9": "223.120.0",
                "Değişim": "%61"
              },
              "Brüt Kar": {
                "2023/9": "96.593.0",
                "2022/9": "55.702.0",
                "Değişim": "%73"
              },
              "Esas Faaliyet Karı": {
                "2023/9": "65.678.0",
                "2022/9": "36.120.0",
                "Değişim": "%82"
              },
              "FAVÖK": {
                "2023/9": "93.325.0",
                "2022/9": "58.057.0",
                "Değişim": "%61"
              },
              "Net Dönem Karı": {
                "2023/9": "69.503.0",
                "38.493.000": "58.057.0",
                "Değişim": "%81"
              }
            }
          }
        ];
      } else if (stock == "ZOREN") {
        return [
          {
            "data": {
              "Satışlar": {
                "2023/9": "23.738.6",
                "2022/9": "19.843.290",
                "Değişim": "%20"
              },
              "Brüt Kar": {
                "2023/9": "3.656.9",
                "2022/9": "3.241.366",
                "Değişim": "%13"
              },
              "Esas Faaliyet Karı": {
                "2023/9": "6.644.2",
                "2022/9": "4.365.860",
                "Değişim": "%52"
              },
              "FAVÖK": {
                "2023/9": "93.325.0",
                "2022/9": "58.057.0",
                "Değişim": "%61"
              },
              "Net Dönem Karı": {
                "2023/9": "69.503.0",
                "38.493.000": "58.057.0",
                "Değişim": "%81"
              }
            }
          }
        ];
      } else {
        return [
          {
            "data": {
              "Satışlar": {
                "2023/9": "358.781.0",
                "2022/9": "223.120.0",
                "Değişim": "%61"
              },
              "Brüt Kar": {
                "2023/9": "96.593.0",
                "2022/9": "55.702.00",
                "Değişim": "%73"
              },
              "Esas Faaliyet Karı": {
                "2023/9": "65.678.0",
                "2022/9": "36.120.0",
                "Değişim": "%82"
              },
              "FAVÖK": {
                "2023/9": "93.325.0",
                "2022/9": "58.057.0",
                "Değişim": "%61"
              },
              "Net Dönem Karı": {
                "2023/9": "69.503.0",
                "38.493.000": "58.057.0",
                "Değişim": "%81"
              }
            }
          }
        ];
      }
    }
    // for (var symbol in data4) {
    //   String newSymbol = "";
    //   if (symbol.value.contains(".IS")) {
    //     newSymbol = symbol.value.substring(0, symbol.value.length - 3);
    //   } else {
    //     newSymbol = symbol.value;
    //   }
    //   var data = await getStringDatas(symbol.value);
    //   List<pw.Widget> strings = [];
    //   List<pw.Widget> value1 = [];
    //   List<pw.Widget> value2 = [];
    //   List<pw.Widget> value3 = [];

    //   newsStrings.add(
    //     title("-$newSymbol-", textStyle4()),
    //   );
    //   strings.add(pw.Text("Bİlanço verileri", style: textStyle5()));
    //   value1.add(pw.Text("2023/9", style: textStyle5()));
    //   value2.add(pw.Text("2022/9", style: textStyle5()));
    //   value3.add(
    //     pw.Text("Değişim(%)", style: textStyle5()),
    //   );

    //   for (var kgvar in data["data"] ?? "N/A") {
    //     String inputString = kgvar[0].toString();

    //     // Güncellenmiş RegExp deseni
    //     RegExp pattern = RegExp(
    //         r'([^\d]+)(\d{4}/\d)\s+(\d+\.\d+)\s+(\d{4}/\d)\s+(\d+\.\d+)\s+Değişim\s+(\%\d+)');
    //     Iterable<RegExpMatch> matches = pattern.allMatches(inputString);

    //     for (RegExpMatch match in matches) {
    //       String prefix = match.group(1)!; // Tarihten önceki kısım
    //       String valuee1 = match.group(3)!; // İlk sayısal değer kısmı
    //       String valuee2 = match.group(5)!; // İkinci sayısal değer kısmı
    //       String change = match.group(6)!; // Değişim kısmı

    //       // Esas Faaliyet Karı, Satışlar ve Brüt Kar kontrolü
    //       if (["Esas Faaliyet Karı", "Satışlar", "Brüt Kar"]
    //           .contains(prefix.trim())) {
    //         strings.add(pw.Text(prefix.trim(), style: textStyle3()));
    //         value1.add(pw.Text(valuee1, style: textStyle3()));
    //         value2.add(pw.Text(valuee2, style: textStyle3()));
    //         value3.add(pw.Text(change, style: textStyle3()));
    //       }
    //     }
    //   }

    //   newsStrings.add(pw.Row(
    //       mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    //       children: [
    //         pw.Column(
    //             crossAxisAlignment: pw.CrossAxisAlignment.start,
    //             children: strings),
    //         pw.Column(
    //             crossAxisAlignment: pw.CrossAxisAlignment.start,
    //             children: value1),
    //         pw.Column(
    //             crossAxisAlignment: pw.CrossAxisAlignment.start,
    //             children: value2),
    //         pw.Column(
    //             crossAxisAlignment: pw.CrossAxisAlignment.center,
    //             children: value3),
    //       ]));

    //   // newsStrings.add(
    //   //   textRow2(
    //   //       "Change Percentage for ${symbol.value}:",
    //   //       "${data["Change_Percentage"] ?? "N/A"}",
    //   //       textStyle3(),
    //   //       textStyle2()),
    //   // );
    //   // newsStrings.add(
    //   //   pw.Text('Sales and Change: ${data["Sales_and_Change"][0] ?? "N/A"}',
    //   //       style: textStyle2()),
    //   // );
    //   newsStrings.add(pw.Text("-$newSymbol News-", style: title2()));
    //   newsStrings.add(
    //       pw.Text("$newSymbol News 1: ${abc['News 1']}", style: textStyle3()));
    //   newsStrings.add(
    //       pw.Text("$newSymbol News 2: ${abc['News 2']}", style: textStyle3()));

    //   newsStrings.add(pw.Text(
    //       "Sentiment Score for $newSymbol:  ${abc['Sentiment Score']}",
    //       style: title2()));
    // }
    for (var symbol in data4) {
      String newSymbol = "";
      if (symbol.value.contains(".IS")) {
        newSymbol = symbol.value.substring(0, symbol.value.length - 3);
      } else {
        newSymbol = symbol.value;
      }
      List<pw.Widget> strings = [];
      List<pw.Widget> value1 = [];
      List<pw.Widget> value2 = [];
      List<pw.Widget> value3 = [];

      newsStrings.add(
        title(newSymbol, textStyle6()),
      );
      strings.add(pw.Text("Balance sheet data", style: textStyle5()));
      value2.add(pw.Text("2022/9", style: textStyle5()));
      value1.add(pw.Text("2023/9", style: textStyle5()));

      value3.add(
        pw.Text("Değişim(%)", style: textStyle5()),
      );

      var a = getMap2(newSymbol);
      strings.add(pw.Text("Sales", style: textStyle3()));
      value2.add(
          pw.Text(a[0]['data']['Satışlar']['2022/9'], style: textStyle3()));
      value1.add(
          pw.Text(a[0]['data']['Satışlar']['2023/9'], style: textStyle3()));

      value3.add(
          pw.Text(a[0]['data']['Satışlar']['Değişim'], style: textStyle3()));
      strings.add(pw.Text("EBITDA", style: textStyle3()));
      value2.add(pw.Text(a[0]['data']['FAVÖK']['2022/9'], style: textStyle3()));
      value1.add(pw.Text(a[0]['data']['FAVÖK']['2023/9'], style: textStyle3()));

      value3
          .add(pw.Text(a[0]['data']['FAVÖK']['Değişim'], style: textStyle3()));
      strings.add(pw.Text("Gross profit", style: textStyle3()));
      value2.add(
          pw.Text(a[0]['data']['Brüt Kar']['2022/9'], style: textStyle3()));
      value1.add(
          pw.Text(a[0]['data']['Brüt Kar']['2023/9'], style: textStyle3()));

      value3.add(
          pw.Text(a[0]['data']['Brüt Kar']['Değişim'], style: textStyle3()));

      strings.add(pw.Text("Main Operating Profit", style: textStyle3()));
      value2.add(pw.Text(a[0]['data']['Esas Faaliyet Karı']['2022/9'],
          style: textStyle3()));
      value1.add(pw.Text(a[0]['data']['Esas Faaliyet Karı']['2023/9'],
          style: textStyle3()));

      value3.add(pw.Text(a[0]['data']['Esas Faaliyet Karı']['Değişim'],
          style: textStyle3()));

      newsStrings.add(pw.Row(
          mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
          children: [
            pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: strings),
            pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: value1),
            pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                children: value2),
            pw.Column(
                crossAxisAlignment: pw.CrossAxisAlignment.center,
                children: value3),
          ]));

      newsStrings.add(pw.Text("$newSymbol News", style: title2()));
      newsStrings.add(pw.Text(
          "$newSymbol News 1: ${getMap(newSymbol)['News 1']}",
          style: textStyle3()));
      newsStrings.add(pw.Text(
          "$newSymbol News 2: ${getMap(newSymbol)['News 2']}",
          style: textStyle3()));
      newsStrings.add(pw.Text(
          "$newSymbol News 3: ${getMap(newSymbol)['News 2']}",
          style: textStyle3()));

      newsStrings.add(pw.Text(
          "Sentiment Score for $newSymbol:  ${getMap(newSymbol)['Sentiment Score'].toString()}",
          style: title2()));
      newsStrings.add(pw.SizedBox(height: 10));
    }

    final pdf = pw.Document();
    pdf.addPage(pw.Page(
        build: (context) => pw.Container(
              width: double.infinity,
              height: double.infinity,
              decoration: const pw.BoxDecoration(
                gradient: pw.LinearGradient(
                  stops: [0.01, 0.12],
                  colors: [PdfColors.deepOrange300, PdfColors.white],
                  begin: pw.Alignment.topLeft,
                  end: pw.Alignment.bottomRight,
                ),
              ),
              child: pw.Column(
                mainAxisAlignment: pw.MainAxisAlignment.start,
                crossAxisAlignment: pw.CrossAxisAlignment.start,
                mainAxisSize: pw.MainAxisSize.max,
                children: [
                  pw.Row(
                    mainAxisAlignment: pw.MainAxisAlignment.end,
                    children: [
                      pw.Text("Infise", style: title1()),
                    ],
                  ),
                  pw.Container(
                    height: 3,
                    width: double.infinity,
                    decoration: const pw.BoxDecoration(
                      color: PdfColors.deepOrange300,
                    ),
                  ),
                  spaceDivider(10),
                  pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Column(
                            mainAxisAlignment: pw.MainAxisAlignment.start,
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                  "${"choosen_expiry".tr()}: ${data2.value.tr()}",
                                  style: textStyle3()),
                              pw.Text(
                                  "${"choosen_indicator".tr()}: ${data.value}",
                                  style: textStyle3()),
                              pw.Text(
                                  "${"choosen_sectors".tr()}: $selectedSectors",
                                  style: textStyle3()),
                              pw.Text(
                                  "${"choosen_stocks".tr()}: $selectedShares",
                                  style: textStyle3()),
                              pw.Text(
                                  "${"day_range".tr()}: ${choosenDayP.toString()}",
                                  style: textStyle3()),
                              pw.Text(
                                  "${"risk_range".tr()}: ${choosenRiskP.toString()}",
                                  style: textStyle3()),
                              pw.Text(
                                  "${"choosen_template".tr()}: ${selectedData.value.tr()}",
                                  style: textStyle3()),
                            ]),
                        pw.Align(
                            child: pw.Text('22.01.2024', style: textStyle3()),
                            alignment: pw.Alignment.centerRight),
                      ]),
                  spaceDivider(30),
                  pw.Column(children: [
                    pw.Row(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Container(
                              height: 550,
                              width: 340,
                              child: pw.Column(
                                  crossAxisAlignment:
                                      pw.CrossAxisAlignment.start,
                                  children: newsStrings)),
                          pw.Padding(
                            padding:
                                const pw.EdgeInsets.only(left: 5, right: 2),
                            child: pw.Container(
                              height: 310,
                              width: 3,
                              color: PdfColors.deepOrange300,
                            ),
                          ),
                          pw.Column(
                              crossAxisAlignment: pw.CrossAxisAlignment.start,
                              children: [
                                title("Exchange Rates (Change)", textStyle4()),
                                pw.SizedBox(height: 10),
                                textRow2(
                                    "USD/TRY:",
                                    "${priceDatas['USD/TRY']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['USD/TRY']['change'] ?? "null"})",
                                    textStyle3(),
                                    textStyle2()),
                                textRow2(
                                    "EUR/TRY:",
                                    "${priceDatas['EUR/TRY']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['EUR/TRY']['change'] ?? "null"})",
                                    textStyle3(),
                                    textStyle2()),
                                textRow2(
                                    "EUR/USD:",
                                    "${priceDatas['EUR/USD']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['EUR/USD']['change']})",
                                    textStyle3(),
                                    textStyle2()),
                                textRow2(
                                    "Dollar Index:",
                                    "${priceDatas['Dollar Index']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['Dollar Index']['change'] ?? "null"})"
                                        .toString(),
                                    textStyle3(),
                                    textStyle2()),
                                pw.SizedBox(height: 10),
                                title("Stock Markets (Change)", textStyle4()),
                                pw.SizedBox(height: 10),
                                textRow2(
                                    "S&P 500:",
                                    "${priceDatas['S&P 500']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['S&P 500']['change'] ?? "null"})",
                                    textStyle3(),
                                    textStyle2()),
                                textRow2(
                                    "DAX:",
                                    "${priceDatas['DAX']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['DAX']['change']})",
                                    textStyle3(),
                                    textStyle2()),
                                textRow2(
                                    "BIST-100:",
                                    "${priceDatas['BIST-100']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['BIST-100']['change'] ?? "null"})",
                                    textStyle3(),
                                    textStyle2()),
                                pw.SizedBox(height: 10),
                                title(
                                    "Commodity Prices (Change)", textStyle4()),
                                pw.SizedBox(height: 10),
                                textRow2(
                                    "Brent (USD/Barrel):",
                                    "${priceDatas['Brent (USD/Barrel)']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['Brent (USD/Barrel)']['change'] ?? "null"})",
                                    textStyle3(),
                                    textStyle2()),
                                textRow2(
                                    "Gold (USD/Ounce):",
                                    "${priceDatas['Gold (USD/Ounce)']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['Gold (USD/Ounce)']['change'] ?? "null"})",
                                    textStyle3(),
                                    textStyle2()),
                                textRow2(
                                    "BTC/USD:",
                                    "${priceDatas['Bitcoin']['price'].toStringAsFixed(2) ?? "null"} (${priceDatas['Bitcoin']['change']})"
                                        .toString(),
                                    textStyle3(),
                                    textStyle2()),
                                pw.SizedBox(height: 160),
                                cornertext(
                                  "“Anyone who believes exponential growth can go on forever in a infinite world is either a madman or an economist.”          -Kenneth E. Boulding",
                                  textStyle3(),
                                ),
                              ])
                        ]),
                  ]),
                  divider(310),
                ],
              ),
            )));

    pdf.addPage(pw.Page(
      build: (context) => pw.Column(
        mainAxisAlignment: pw.MainAxisAlignment.start,
        children: images,
      ),
    ));

    final String dir = (await getApplicationDocumentsDirectory()).path;
    final String path = '$dir/report.pdf';
    final File file = File(path);
    await file.writeAsBytes(await pdf.save());

    return file;
  }

  pw.Widget divider(double? width) {
    return pw.Container(
      height: 3,
      width: width ?? double.infinity,
      decoration: const pw.BoxDecoration(
        color: PdfColors.deepOrange300,
      ),
    );
  }

  tableRow(List<String> attributes, pw.TextStyle textStyle) {
    return pw.TableRow(
      children: attributes
          .map(
            (e) => pw.Text(
              "  $e",
              style: textStyle,
            ),
          )
          .toList(),
    );
  }

  pw.Widget textRow(List<String> titleList, pw.TextStyle textStyle) {
    return pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      children: titleList
          .map(
            (e) => pw.Padding(
              padding: const pw.EdgeInsets.symmetric(horizontal: 8.0),
              child: pw.Text(
                e,
                style: textStyle,
              ),
            ),
          )
          .toList(),
    );
  }

  pw.Widget textRow2(String titleList1, String titlelist2,
      pw.TextStyle textStyle, pw.TextStyle ts2) {
    return pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.Text(
            titleList1,
            style: textStyle,
          ),
          pw.Text(
            titlelist2,
            style: ts2,
          ),
        ]);
  }

  pw.Widget title(String title, pw.TextStyle style) {
    return pw.Text(title, style: style);
  }

  @override
  // ignore: avoid_renaming_method_parameters
  Future<void> mailsend(Future<File> pdf, String semail) async {
    const String email = "infiseapp1@gmail.com";
    final smtpServer = gmail(email, 'lxyrtvnymqifqfza');
    final File pdfFile = await pdf;

    final message = Message()
      ..from = const Address(email, 'Infise')
      ..recipients.add(semail)
      ..subject = 'InRepo Raporunuz Başarıyla Oluşturuldu!'
      ..text = "İşte raporunuz:";
    debugPrint(email);
    message.attachments.add(
      FileAttachment(pdfFile)
        ..location = Location.attachment
        ..fileName = 'order_report.pdf',
    );

    try {
      final sendReport = await send(message, smtpServer);
      debugPrint('Message sent: $sendReport');
    } on MailerException catch (e) {
      debugPrint('Message not sent. $e');
    }
  }

  @override
  Future<Map<dynamic, dynamic>> getStockData() {
    return Future.value({});
  }
}
