import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';

class AuthService with ChangeNotifier {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get user => _auth.currentUser;

  Future<User?> signInWithEmailAndPassword(String email, String password) async {
    try {
      final userCred = await _auth.signInWithEmailAndPassword(email: email, password: password);
      return userCred.user;
    } on FirebaseException catch (e) {
      throw Exception("${e.message}");
    }
  }

  Future<User?> registerWithEmailAndPassword(String email, String password) async {
     try {
       final userCred = await _auth.createUserWithEmailAndPassword(email: email, password: password);
       return userCred.user;
     } on FirebaseException catch (e) {
       throw Exception("${e.message}");
     }
  }

  Future<void> signOut() async {
    try {
      await _auth.signOut();
    } on FirebaseAuthException {
      rethrow;
    }
  }
}