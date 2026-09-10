// ignore_for_file: non_constant_identifier_names, unnecessary_getters_setters

import 'package:flutter/material.dart';
import 'package:infise_apps/services/firebase_services/auth_base.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/services/firebase_services/user_repository.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/models/user_model.dart';
import 'package:uuid/uuid.dart';

enum ViewState { idle, busy }


class UserViewModel with ChangeNotifier implements AuthBase {
  ViewState _state = ViewState.idle;
  final UserRepository _userRepository = locator<UserRepository>();
  UserModel? _user;
  String? emailHata;
  String? passHata;
  String? telHata;

  UserModel? get user => _user;

  ViewState get state => _state;

  set state(ViewState value) {
    _state = value;
    notifyListeners();
  }

  UserViewModel() {
    currentUser();
    notifyListeners();
  }

  @override
  Future<UserModel?> currentUser() async {
    try {
      state = ViewState.busy;
      _user = await _userRepository.currentUser();
      return _user;
    } finally {
      state = ViewState.idle;
    }
  }

  Future<List<Map<String, dynamic>>?> fetchDatas(String userID) async {
    try {
      state = ViewState.busy;
      var data = await _userRepository.getInrepoDatasToDB(userID);
      _user!.inrepos = data;
      return data;
    } finally {
      state = ViewState.idle;
      notifyListeners();
    }
  }

  @override
  Future<bool> signOut() async {
    try {
      _state = ViewState.busy;
      bool sonuc = await _userRepository.signOut();
      _user = null;
      return sonuc;
    } finally {
      _state = ViewState.idle;
      notifyListeners();
    }
  }

  @override
  Future<UserModel?> signInAnonymously() async {
    try {
      _state = ViewState.busy;
      _user = await _userRepository.signInAnonymously();
      return _user;
    } finally {
      _state = ViewState.idle;
      notifyListeners();
    }
  }

  @override
  Future<UserModel?> signInWithGoogle() async {
    try {
      _state = ViewState.busy;
      _user = await _userRepository.signInWithGoogle();
      return _user;
    } finally {
      _state = ViewState.idle;
    }
  }

  @override
  Future<UserModel?> signInWithFaceBook() async {
    try {
      _state = ViewState.busy;
      _user = await _userRepository.signInWithFaceBook();
      return _user;
    } finally {
      _state = ViewState.idle;
    }
  }

  @override
  Future<UserModel?> createUserWithEmailAndPassword(String email,
      String password, String name, String surname, String telephone) async {
    if (_emailPasswordCheck(email, password)) {
      try {
        _state = ViewState.busy;
        _user = await _userRepository.createUserWithEmailAndPassword(
            email, password, name, surname, telephone);
        return _user;
      } finally {
        _state = ViewState.idle;
      }
    } else {
      return null;
    }
  }

  @override
  Future<UserModel?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      if (_emailPasswordCheck(email, password)) {
        _state = ViewState.busy;
        _user =
            await _userRepository.signInWithEmailAndPassword(email, password);
        return _user;
      } else {
        return null;
      }
    } finally {
      _state = ViewState.idle;
      notifyListeners();
    }
  }

  bool _emailPasswordCheck(String email, String sifre) {
    var sonuc = true;
    if (sifre.length < 6) {
      passHata = "En az 6 karakter olmalı";
      sonuc = false;
    } else {
      passHata = null;
    }
    if (!email.contains('@')) {
      emailHata = "Geçersiz email girildi";
      sonuc = false;
    } else {
      emailHata = null;
    }
    return sonuc;
  }

  Future<bool> addInrepoDataToDB(
      UserViewModel user, InRepoFinalData inRepoFinalData) async {
    try {
      _state = ViewState.busy;
      String fullUuid = const Uuid().v4();
      String docId = fullUuid.substring(0, 25);
      var sonuc = await _userRepository.addInrepoDataToDB(
        user,
        inRepoFinalData,
        docId,
      );
      return sonuc;
    } catch (e) {
      debugPrint(e.toString());
      return false;
    } finally {
      _state = ViewState.idle;
      notifyListeners();
    }
  }

  Future<List<Map<String, dynamic>>?> getInrepoDatasToDB(String userID) async {
    try {
      _state = ViewState.busy;
      var a = await _userRepository.getInrepoDatasToDB(userID);
      return a;
    } finally {
      _state = ViewState.idle;
    }
  }

  Future<bool> removeInrepoDatasToDB(
      UserViewModel user, String userID, String docID) async {
    try {
      _state = ViewState.busy;
      return await _userRepository.removeInrepoDatasToDB(user, userID, docID);
    } finally {
      _state = ViewState.idle;
      notifyListeners();
    }
  }

  @override
  bool checkUser() {
    try {
      _state = ViewState.busy;
      return _userRepository.checkUser();
    } finally {
      _state = ViewState.idle;
    }
  }
}
