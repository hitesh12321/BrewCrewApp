// ignore_for_file: camel_case_types

import 'package:cofeebrew/screens/signup.dart';
import 'package:cofeebrew/services/authentication/AuthFunction.dart';
import 'package:cofeebrew/customWidgets/snackBar.dart';
import 'package:cofeebrew/screens/Signin.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class homePage extends StatefulWidget {
  const homePage({super.key});

  @override
  State<homePage> createState() => _homePageState();
}

class _homePageState extends State<homePage> {
  Authentication auth = Authentication();

  logout() async {
    try {
      await auth.signOut();
    } on FirebaseAuthException catch (ex) {
      CustomSnackBar.showSnackBar(context, "${ex.code}");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            logout();
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => SignupPage()),
            );
          },
          child: Text("logout"),
        ),
      ),
    );
  }
}
