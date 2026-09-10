// ignore_for_file: await_only_futures

import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:infise_apps/services/markets_services/intervals_services.dart';
import 'package:infise_apps/services/markets_services/markets_base.dart';
import 'package:infise_apps/utils/models/markets_data_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MarketsDataServices implements MarketsBase {
  final FirebaseFirestore firebaseAuth = FirebaseFirestore.instance;

  @override
  Future<MarketsModel?> getData() async {
    // Shared preferences'tan veriyi al
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? storedData = prefs.getString('bist100Data');
    QuerySnapshot querySnapshot = await firebaseAuth.collection('datas').get();

    if (storedData != null) {
  debugPrint("Caching data");

  // Retrieve data from Firestore query
  var data = querySnapshot.docs.map((doc) {
    var docData = doc.data() as Map<String, dynamic>;
    return {
      'percent': docData['percent'],
      'price': docData['price'],
    };
  }).toList();

  // Retrieve and decode stored data from SharedPreferences
  List<Map<String, dynamic>> decodedData = decodeStoredData(storedData);

  // Merge the two sets of data without affecting price and percent values
  List<Map<String, dynamic>> mergedData = List.generate(
    data.length,
    (index) => {
      'percent': data[index]['percent'],
      'price': data[index]['price'],
      'description': decodedData[index]['description'],
      'short_name': decodedData[index]['short_name'],
      'name': decodedData[index]['name'],
    },
  );

  debugPrint(mergedData.toString());

  return MarketsModel(bist100data: mergedData);
}


    // Eğer shared preferences boşsa veya veriler uyuşmuyorsa, Firestore'dan veriyi çek
    var data = querySnapshot.docs.map((doc) {
      var docData = doc.data() as Map<String, dynamic>;
      return {
        'description': docData['description'],
        'short_name': docData['short_name'],
        'name': docData['name'],
        'percent': docData['percent'],
        'price': docData['price'],
      };
    }).toList();

    // Veriyi shared preferences'a kaydet
    List<Map<String, dynamic>> processedData = data.map((item) {
      return {
        'short_name': item['short_name'],
        'name': item['name'],
        'description': item['description'],
      };
    }).toList();

    // Veriyi shared preferences'a kaydet
    prefs.setString('bist100Data', encodeData(processedData));

    debugPrint(data.toString());
    // Price ve percent değerlerini içeren veriyi geri döndür
    return MarketsModel(bist100data: data);
  }

  List<Map<String, dynamic>> decodeStoredData(String storedData) {
    // JSON veriyi çözme örneği
    // Eğer veri JSON formatında saklanıyorsa, json.decode kullanabilirsin
    try {
      return List<Map<String, dynamic>>.from(json.decode(storedData));
    } catch (e) {
      debugPrint("Hata decodeStoredData: $e");
      return [];
    }
  }

  String encodeData(List<Map<String, dynamic>> data) {
    // JSON veriyi kodlama örneği
    // Eğer veriyi JSON formatında saklamak istiyorsan, json.encode kullanabilirsin
    try {
      return json.encode(data);
    } catch (e) {
      debugPrint("Hata encodeData: $e");
      return '';
    }
  }

  @override
  Future<List<double>> getStockData(
      String symbol, IntervalServices intervalServices) async {
    CollectionReference datasCollection = firebaseAuth.collection('datas');

    QuerySnapshot querySnapshot =
        await datasCollection.where('short_name', isEqualTo: symbol).get();

    if (querySnapshot.docs.isNotEmpty) {
      // Belge bulunduğunda
      DocumentSnapshot document = querySnapshot.docs.first;
      var prices = document['prices']; // array is now List<dynamic>
      List<double> doubles = List<double>.from(prices);

      debugPrint(doubles.toString());
      return doubles;
    } else {
      debugPrint("unsucces");
      // Belge bulunamadığında
      return [];
    }
  }

  @override
  Future<Map<String, dynamic>> getPriceAndPercent(String shortName) async {
    try {
      // Firestore bağlantısı oluştur
      CollectionReference datasCollection = firebaseAuth.collection('datas');

      QuerySnapshot querySnapshot =
          await datasCollection.where('short_name', isEqualTo: shortName).get();

      // Belge var mı kontrol et
      if (querySnapshot.docs.isNotEmpty) {
        // Belge varsa, price ve percent değerlerini al ve geri döndür
        DocumentSnapshot document = querySnapshot.docs.first;
        return {
          'price': document['price'],
          'percent': document['percent'],
        };
      } else {
        // Belge yoksa boş bir harita döndür
        return {};
      }
    } catch (e) {
      // Hata durumunda boş bir harita döndür
      debugPrint('Hata: $e');
      return {};
    }
  }
}
