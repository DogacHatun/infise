import 'package:infise_apps/utils/models/user_model.dart';

abstract class AuthBase {
  bool checkUser();
  Future<UserModel?> currentUser();
  Future<UserModel?> signInAnonymously();
  Future<bool> signOut();
  Future<UserModel?> signInWithGoogle();
  Future<UserModel?> signInWithFaceBook();
  Future<UserModel?> signInWithEmailAndPassword(String email, String password);
  Future<UserModel?> createUserWithEmailAndPassword(String email,
      String password, String name, String surname, String telephone);
}
