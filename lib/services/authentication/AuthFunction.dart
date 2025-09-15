// ignore_for_file: avoid_print, dead_code, unnecessary_null_comparison, unused_local_variable, unused_element

import 'package:cofeebrew/models/user.dart';
import 'package:firebase_auth/firebase_auth.dart';

class Authentication {
  final _auth = FirebaseAuth.instance;

  //signinAnon
  Future<Appuser?> loginAnon() async {
    try {
      final result = await _auth.signInAnonymously();
      final appuser = result.user!;

      return Appuser(uid: appuser.uid);
    } on FirebaseAuthException catch (ex) {
      print("error ::::in signin Anon ${ex.code}");
      return null;
    }

    // print(" UserID ::::   ${user?.uid}");

    // if (result != null) {

    // } else {
    //   print('error::::::::::::::::::::::::::: in loginanon');
    //   return null;
    // }
  }

  // login
  Future<Appuser?> Signin(String email, String password) async {
   
      final result = await _auth.signInWithEmailAndPassword(
        email: email,
        password: password,
      );
      final appuser = result.user!;
      return Appuser(uid: appuser.uid);
    
  }

  //Signupiwthemailand password

  Future Signup(String email, String password) async {
  
      final result = await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );
      final appuser = result.user!;
      return Appuser(uid: appuser.uid);
  }

    // Forget password with email

    

    Future signOut() async {

        await _auth.signOut();
    
    }

    // Future<Appuser?> getCurrentUser() async {
    //   try {
    //   final   appuser = _auth.currentUser;

    //     if(appuser.)
    //   } catch (e) {
    //     print("error :::: $e");
    //     return null;
    //   }
    // }
  }
