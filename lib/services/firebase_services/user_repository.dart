// ignore_for_file: unrelated_type_equality_checks, non_constant_identifier_names

import 'package:infise_apps/services/firebase_services/auth_base.dart';
import 'package:infise_apps/services/firebase_services/fake_auth_service.dart';
import 'package:infise_apps/services/firebase_services/firebase_auth_service.dart';
import 'package:infise_apps/services/firebase_services/firestore_services/firestore_db_services.dart';
import 'package:infise_apps/services/locator.dart';
import 'package:infise_apps/utils/models/inrepo_value_model.dart';
import 'package:infise_apps/utils/models/user_model.dart';
import 'package:infise_apps/utils/models/view%20model/user_view_model.dart';

enum AppMode { debug, release }

class UserRepository implements AuthBase {
  final AuthServices _firebaseAuthService = locator<AuthServices>();
  final FakeAuthServices _fakeAuthService = locator<FakeAuthServices>();
  final FirestoreDBService _FDBService = locator<FirestoreDBService>();

  AppMode appMode = AppMode.release;

  @override
  Future<UserModel?> currentUser() async {
    if (AppMode == AppMode.debug) {
      return await _fakeAuthService.currentUser();
    } else {
      UserModel? user = await _firebaseAuthService.currentUser();
      return user != null ? await _FDBService.readUser(user.userID) : null;
    }
  }

  @override
  Future<bool> signOut() async {
    if (AppMode == AppMode.debug) {
      return await _fakeAuthService.signOut();
    } else {
      return await _firebaseAuthService.signOut();
    }
  }

  @override
  Future<UserModel?> signInAnonymously() async {
    if (AppMode == AppMode.debug) {
      return await _fakeAuthService.signInAnonymously();
    } else {
      return await _firebaseAuthService.signInAnonymously();
    }
  }

  @override
  Future<UserModel?> signInWithGoogle() async {
    if (AppMode == AppMode.debug) {
      return await _fakeAuthService.signInWithGoogle();
    } else {
      UserModel? user = await _firebaseAuthService.signInWithGoogle();
      return await _FDBService.readUser(user!.userID);
    }
  }

  @override
  Future<UserModel?> signInWithFaceBook() async {
    if (AppMode == AppMode.debug) {
      return await _fakeAuthService.signInWithFaceBook();
    } else {
      UserModel? user = await _firebaseAuthService.signInWithFaceBook();

      return await _FDBService.readUser(user!.userID);
    }
  }

  @override
  Future<UserModel?> createUserWithEmailAndPassword(String email,
      String password, String name, String surname, String telephone) async {
    if (AppMode == AppMode.debug) {
      return await _fakeAuthService.createUserWithEmailAndPassword(
          email, password, name, surname, telephone);
    } else {
      UserModel? user =
          await _firebaseAuthService.createUserWithEmailAndPassword(
              email, password, name, surname, telephone);
      bool sonuc = await _FDBService.saveUser(
          user, name, surname, telephone, DateTime.now());
      if (sonuc) {
        return await _FDBService.readUser(user!.userID);
      } else {
        return null;
      }
    }
  }

  @override
  Future<UserModel?> signInWithEmailAndPassword(
      String email, String password) async {
    if (AppMode == AppMode.debug) {
      return await _fakeAuthService.signInWithEmailAndPassword(email, password);
    } else {
      UserModel? user = await _firebaseAuthService.signInWithEmailAndPassword(
          email, password);
      return await _FDBService.readUser(user!.userID);
    }
  }

  Future<bool> addInrepoDataToDB(
      UserViewModel user, InRepoFinalData inRepoFinalData, String docId) async {
    if (AppMode == AppMode.debug) {
      return Future.value(true);
    } else {
      return await _FDBService.addInrepoDataToDB(user, inRepoFinalData, docId);
    }
  }

  Future<List<Map<String, dynamic>>?> getInrepoDatasToDB(String userID) async {
    if (AppMode == AppMode.debug) {
      List<Map<String, dynamic>> a = [];
      return await Future.value(a);
    } else {
      return await _FDBService.getInrepoDatasToDB(userID);
    }
  }

  Future<bool> removeInrepoDatasToDB(
      UserViewModel user, String userID, String docID) async {
    if (AppMode == AppMode.debug) {
      return await Future.value(true);
    } else {
      return await _FDBService.removeInrepoDatasToDB(user, userID, docID);
    }
  }

  @override
  bool checkUser() {
    if (AppMode == AppMode.debug) {
      return true;
    } else {
      return _firebaseAuthService.checkUser();
    }
  }
}
