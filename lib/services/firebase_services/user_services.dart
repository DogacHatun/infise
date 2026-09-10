import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final userCollection = FirebaseFirestore.instance.collection("users");

final emailprovider = StateProvider<String>((ref) =>
    FirebaseAuth.instance.currentUser!.isAnonymous ||
            FirebaseAuth.instance.currentUser == null
        ? "Email Yok"
        : FirebaseAuth.instance.currentUser!.email ?? "Email Yok");

final firebaseAuth = FirebaseAuth.instance;
