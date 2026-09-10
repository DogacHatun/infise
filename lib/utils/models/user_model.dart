// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:cloud_firestore/cloud_firestore.dart';

class UserModel {
  final String userID;
  String email;
  String name;
  String surname;
  String telephone;
  DateTime createdAt;
  List<Map<String, dynamic>>? inrepos;

  UserModel({
    required this.userID,
    required this.email,
    required this.name,
    required this.surname,
    required this.telephone,
    required this.createdAt,
  });
  Map<String, dynamic> toMap() {
    return {
      "userID": userID,
      "email": email,
      "name": name,
      "surname": surname,
      "createdAt": createdAt,
      "telephone": telephone,
    };
  }

  @override
  String toString() =>
      "INFOS: $userID ,$email,$name,$surname,$createdAt,$telephone";

  UserModel.fromMap(Map<String, dynamic> map)
      : userID = map['userID'],
        email = map['email'],
        name = map['name'],
        surname = map['surname'],
        telephone = map['telephone'],
        inrepos = map['inrepos'],
        createdAt = (map['createdAt'] as Timestamp).toDate();
}
