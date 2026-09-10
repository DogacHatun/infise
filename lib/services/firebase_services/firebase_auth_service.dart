// ignore_for_file: await_only_futures

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:infise_apps/services/firebase_services/auth_base.dart';
import 'package:infise_apps/utils/models/user_model.dart';

class AuthServices implements AuthBase {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;

  @override
  Future<UserModel?> currentUser() async {
    User? user = await _firebaseAuth.currentUser;
    if (user != null) {
      return _userFromFirebase(
        user,
      );
    } else {
      return null;
    }
  }

  UserModel _userFromFirebase(
    User user,
  ) {
    return UserModel(
      userID: user.uid,
      email: user.email ?? "",
      name: "",
      surname: "",
      telephone: "",
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<bool> signOut() async {
    try {
      final googleSignIn = GoogleSignIn();
      await googleSignIn.signOut();
      await _firebaseAuth.signOut();
      return true;
    } catch (e) {
      debugPrint("sign out HATA----$e");
      return false;
    }
  }

  @override
  Future<UserModel?> signInAnonymously() async {
    try {
      UserCredential sonuc = await _firebaseAuth.signInAnonymously();
      return _userFromFirebase(sonuc.user!);
    } catch (e) {
      debugPrint("Anonim hesap HATA----$e");
      return null;
    }
  }

  @override
  Future<UserModel?> signInWithGoogle() async {
    GoogleSignIn googlesignin = GoogleSignIn();
    GoogleSignInAccount? googleuser = await googlesignin.signIn();
    debugPrint("a");

    if (googleuser != null) {
      GoogleSignInAuthentication googleauth = await googleuser.authentication;
      if (googleauth.idToken != null && googleauth.accessToken != null) {
        UserCredential sonuc = await _firebaseAuth.signInWithCredential(
            GoogleAuthProvider.credential(
                idToken: googleauth.idToken,
                accessToken: googleauth.accessToken));
        User? user = sonuc.user;
        return _userFromFirebase(user!);
      } else {
        return null;
      }
    } else {
      debugPrint("a");
      return null;
    }
  }

  @override
  Future<UserModel?> signInWithFaceBook() {
    throw UnimplementedError();
  }

  @override
  Future<UserModel?> createUserWithEmailAndPassword(String email,
      String password, String name, String surname, String telephone) async {
    UserCredential sonuc = await _firebaseAuth.createUserWithEmailAndPassword(
        email: email, password: password);
    return _userFromFirebase(sonuc.user!);
  }

  @override
  Future<UserModel?> signInWithEmailAndPassword(
      String email, String password) async {
    try {
      UserCredential sonuc = await _firebaseAuth.signInWithEmailAndPassword(
          email: email, password: password);
      return _userFromFirebase(sonuc.user!);
    } catch (e) {
      return null;
    }
  }

  @override
  bool checkUser() {
    if (_firebaseAuth.currentUser == null) {
      return false;
    } else if (_firebaseAuth.currentUser!.isAnonymous) {
      return false;
    } else if (!_firebaseAuth.currentUser!.isAnonymous &&
        _firebaseAuth.currentUser != null) {
      return true;
    } else {
      return false;
    }
  }
}
