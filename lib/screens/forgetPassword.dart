// ignore_for_file: camel_case_types, file_names, use_build_context_synchronously

import 'package:cofeebrew/AuthWrapper.dart';
import 'package:cofeebrew/services/authentication/AuthFunction.dart';
import 'package:cofeebrew/customWidgets/snackBar.dart';
import 'package:cofeebrew/customWidgets/textfield.dart';
import 'package:cofeebrew/screens/Signin.dart';

import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class forgetPassword extends StatefulWidget {
  const forgetPassword({super.key});

  @override
  State<forgetPassword> createState() => _forgetPasswordState();
}

class _forgetPasswordState extends State<forgetPassword> {
  TextEditingController emailController = TextEditingController();
  String hintText = "Email";
  bool isLoading = false;
  Authentication auth = Authentication();

  Future<void> forgetPassword(String email) async {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (email.isEmpty) {
      CustomSnackBar.showSnackBar(context, "Please fill all the fields");
      return;
    }
    if (!emailRegex.hasMatch(email)) {
      CustomSnackBar.showSnackBar(context, "invalid email");

      return;
    }
    setState(() {
      isLoading = true;
    });
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => Signin()),
      );
    } on FirebaseAuthException catch (ex) {
      if (ex.code == 'user-not-found') {
        CustomSnackBar.showSnackBar(context, "No user found for that email");
      } else if (ex.code == 'invalid-email') {
        CustomSnackBar.showSnackBar(context, "Enter a Valid Email");
      } else {
        CustomSnackBar.showSnackBar(context, ex.code);
      }
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Forget Password Page"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,

          children: [
            customTextField(controller: emailController, hintText: hintText),
            Gap(10),

            ElevatedButton(
              onPressed: () {
                forgetPassword(emailController.text);
              },
              child: Text("Forget Password"),
            ),
          ],
        ),
      ),
    );
  }
}
