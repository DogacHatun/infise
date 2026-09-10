// ignore_for_file: body_might_complete_normally_nullable

import 'package:infise_apps/services/firebase_services/auth_base.dart';
import 'package:infise_apps/utils/models/user_model.dart';

class FakeAuthServices implements AuthBase {
  String userID = "1231241232131231312312";

  @override
  Future<UserModel?> currentUser() async {
    return await Future.value(UserModel(
        userID: "createduserid",
        email: "fakeemail.com",
        name: "",
        surname: "",
        telephone: "",
        createdAt: DateTime.now()));
  }

  @override
  Future<bool> signOut() async {
    return Future.value(true);
  }

  @override
  Future<UserModel?> signInAnonymously() async {
    return await Future.delayed(
        const Duration(seconds: 2),
        () => UserModel(
            userID: "createduserid",
            email: "fakeemail.com",
            name: "",
            surname: "",
            telephone: "",
            createdAt: DateTime.now()));
  }

  @override
  Future<UserModel?> signInWithGoogle() async {
    await Future.delayed(
        const Duration(seconds: 2),
        () => UserModel(
            userID: "createduserid",
            email: "fakeemail.com",
            name: "",
            surname: "",
            telephone: "",
            createdAt: DateTime.now()));
  }

  @override
  Future<UserModel?> signInWithFaceBook() async {
    await Future.delayed(
        const Duration(seconds: 2),
        () => UserModel(
            userID: "createduserid",
            email: "fakeemail.com",
            name: "",
            surname: "",
            telephone: "",
            createdAt: DateTime.now()));
  }

  @override
  Future<UserModel?> createUserWithEmailAndPassword(String email,
      String password, String name, String surname, String telephone) async {
    await Future.delayed(
        const Duration(seconds: 2),
        () => UserModel(
            userID: "createduserid",
            email: "fakeemail.com",
            name: "",
            surname: "",
            telephone: "",
            createdAt: DateTime.now()));
  }

  @override
  Future<UserModel?> signInWithEmailAndPassword(
      String email, String password) async {
    await Future.delayed(
        const Duration(seconds: 2),
        () => UserModel(
            userID: "createduserid",
            email: "fakeemail.com",
            name: "",
            surname: "",
            telephone: "",
            createdAt: DateTime.now()));
  }

  @override
  bool checkUser() {
    throw UnimplementedError();
  }
}
