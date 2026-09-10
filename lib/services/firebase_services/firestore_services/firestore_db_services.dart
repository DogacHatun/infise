// ignore_for_file: await_only_futures

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:infise_apps/services/firebase_services/firestore_services/db_base.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/models/user_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

class FirestoreDBService implements DBBase {
  final FirebaseFirestore firebaseAuth = FirebaseFirestore.instance;

  @override
  Future<bool> saveUser(UserModel? user, String name, String surname,
      String telephone, DateTime createdAt) async {
    user = UserModel(
        userID: user!.userID,
        email: user.email,
        name: name,
        surname: surname,
        telephone: telephone,
        createdAt: createdAt);
    await firebaseAuth.collection('users').doc(user.userID).set(user.toMap());

    DocumentSnapshot okunanUser =
        await FirebaseFirestore.instance.doc("users/${user.userID}").get();

    if (okunanUser.exists) {
      Map<String, dynamic>? okunanUserInfoMap =
          okunanUser.data() as Map<String, dynamic>?;

      if (okunanUserInfoMap != null) {
        UserModel okunanUserBilgileriNesne =
            UserModel.fromMap(okunanUserInfoMap);
        debugPrint(okunanUserBilgileriNesne.toString());
        return true;
      } else {
        debugPrint("Error: Data is null");
        return false;
      }
    } else {
      debugPrint("Error: Document does not exist");
      return false;
    }
  }

  @override
  Future<UserModel?> readUser(String userID) async {
    DocumentSnapshot okunanUser =
        await firebaseAuth.collection("users").doc(userID).get();
    var inrepoList = await getInrepoDatasToDB(userID);
    if (okunanUser.data() == null) {
      return null;
    } else {
      Map<String, dynamic>? okunanUserBilgileriMap =
          okunanUser.data() as Map<String, dynamic>;

      UserModel? okunanuser = UserModel.fromMap(okunanUserBilgileriMap);
      okunanuser.inrepos = inrepoList ?? [];
      return okunanuser;
    }
  }

  @override
  Future<bool> addInrepoDataToDB(
      UserViewModel user, InRepoFinalData inRepoFinalData, String docId) async {
    InRepoFinalData data = InRepoFinalData(
        createdAt: DateTime.now().toString(),
        inrepoUID: docId,
        indicator: inRepoFinalData.indicator,
        sectors: inRepoFinalData.sectors,
        shares: inRepoFinalData.shares,
        selectedDay: inRepoFinalData.selectedDay,
        dayPercent: inRepoFinalData.dayPercent,
        riskPercent: inRepoFinalData.riskPercent);

    try {
      user.fetchDatas(user.user!.userID);
      await firebaseAuth
          .collection('users')
          .doc(user.user!.userID)
          .collection('Inrepos')
          .doc(docId)
          .set(data.toMap());
      return true;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }

  @override
  Future<List<Map<String, dynamic>>?> getInrepoDatasToDB(String userID) async {
    try {
      QuerySnapshot inrepoSnapshot = await FirebaseFirestore.instance
          .collection("users/$userID/Inrepos")
          .get();

      List<Map<String, dynamic>> inrepoDataList = [];
      for (var document in inrepoSnapshot.docs) {
        inrepoDataList.add(document.data() as Map<String, dynamic>);
      }

      return inrepoDataList;
    } catch (e) {
      debugPrint("Hata oluştu: $e");
      return [];
    }
  }

  Future<bool> removeInrepoDatasToDB(
      UserViewModel user, String userID, String docID) async {
    try {
      await firebaseAuth
          .collection('users')
          .doc(userID)
          .collection('Inrepos')
          .doc(docID)
          .delete();
      user.fetchDatas(user.user!.userID);
      return true;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    }
  }
}
