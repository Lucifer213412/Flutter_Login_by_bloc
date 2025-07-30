import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:login_project_by_bloc/data/models/chatscreen_model.dart';

class AuthenticationServices {
  static Future<bool> signUpWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
      debugPrint(
        'IN async for aauthentication service in try block for sign up',
      );

        final userCredential = await FirebaseAuth.instance
        .createUserWithEmailAndPassword(email: email, password: password);

    await FirebaseFirestore.instance
        .collection("users")
        .doc(userCredential.user!.uid)
        .set({
          'email': email,
          'uid': userCredential.user!.uid,
          "password": password, // ⚠️ Storing plain password is insecure!
        });


      // final userCredential = await FirebaseAuth.instance
      //     .createUserWithEmailAndPassword(email: email, password: password)
      //     .then((v) {
      //       FirebaseFirestore.instance
      //           .collection("users")
      //           .doc(FirebaseAuth.instance.currentUser!.uid)
      //           .set({
      //             'email': email,
      //             'uid': FirebaseAuth.instance.currentUser!.uid,
      //             "password": password,
      //           })
      //           .onError((e, _) => debugPrint("Error writing document: $e"));

      //       debugPrint(
      //         'IN async for aauthentication service in then block for sign up after sucess of all',
      //       );
      //     });
      print(userCredential.credential);
      return true;
    } catch (e, stackTrace) {
      debugPrint("Errorrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr = $e");
      debugPrint("Stack Trace = $stackTrace");
      return false;
    }
  }
}

class LoginFirebaseService {
  Future<Userdata?> loginPageServices(String email, String password) async {
    try {
      final userCredential = await FirebaseAuth.instance
          .signInWithEmailAndPassword(email: email, password: password)
          .then((value) {
          });
      return userCredential;
    } catch (e, stackTrace) {
      debugPrint("Error = $e");
      debugPrint("Stack Trace = $stackTrace");
      return null;
    }

  }

  Future<List<Userdata>> fetchAllUsers() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('users')
          .get();
      return querySnapshot.docs
          .map((doc) => Userdata.fromFirestore(doc, null))
          .toList();
    } catch (e) {
      return [];
    }
  }

  Future<List<MessageModel>> fetchMessages(String chatId) async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('messagesInfo')
          .doc(chatId)
          .collection('messages')
          .get();
      return querySnapshot.docs
          .map((doc) => MessageModel.fromFirestore(doc, null))
          .toList();
    } catch (e) {
      debugPrint('Error fetching messages: $e');
      return [];
    }
  }

  Future<List<ChatscreenModel>> fetchingAllchats() async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection('messagesInfo')
          .get();
      return querySnapshot.docs
          .map((doc) => ChatscreenModel.fromFirestore(doc, null))
          .toList();
    } catch (e) {
      debugPrint('Error fetching users: $e');
      return [];
    }
  }
}
