// ignore_for_file: use_build_context_synchronously, prefer_final_fields

import 'package:cofeebrew/AuthWrapper.dart';
import 'package:cofeebrew/services/authentication/AuthFunction.dart';
import 'package:cofeebrew/customWidgets/snackBar.dart';
import 'package:cofeebrew/customWidgets/textfield.dart';
import 'package:cofeebrew/screens/homepage.dart';
import 'package:cofeebrew/services/database/database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController confirmPasswordController = TextEditingController();
  late Authentication _auth = Authentication();
  bool isLoading = false;

  Future<void> signup(
    String email,
    String password,
    String confirmPassword,
  ) async {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      CustomSnackBar.showSnackBar(context, "Please fill all the fields");

      return;
    }
    if (!emailRegex.hasMatch(email)) {
      CustomSnackBar.showSnackBar(context, "invalid email");

      return;
    }
    if (password.length < 6) {
      CustomSnackBar.showSnackBar(
        context,
        "enter a proper password minimum 6 characters",
      );

      return;
    }
    if (password != confirmPassword) {
      CustomSnackBar.showSnackBar(context, "Passwords do not match");

      return;
    }
    setState(() {
      isLoading = true;
    });
    try {
      final user = await _auth.Signup(email, password);
      if (user != null) {
        CustomSnackBar.showSnackBar(
          context,
          "Signup Successful  uid ::: ${user.uid}",
        );
        await DataBaseService(uid: user.uid).updateUserData("0", "manas", 100);
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => homePage()),
        );
      }
    } on FirebaseAuthException catch (ex) {
      if (ex.code == 'email-already-in-use') {
        CustomSnackBar.showSnackBar(context, "Email already in use");
      } else if (ex.code == 'invalid-email') {
        CustomSnackBar.showSnackBar(context, "enter a valid email format");
      } else {
        CustomSnackBar.showSnackBar(context, ex.code);
        rethrow;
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
        title: Text("Signup Page"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),
      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  customTextField(
                    controller: emailController,
                    hintText: "Email",
                  ),
                  Gap(15),
                  customTextField(
                    controller: passwordController,
                    hintText: "Password",
                  ),
                  Gap(15),
                  customTextField(
                    controller: confirmPasswordController,
                    hintText: "Confirm Password",
                  ),
                  Gap(15),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          signup(
                            emailController.text,
                            passwordController.text,
                            confirmPasswordController.text,
                          );
                        },
                        child: Text('Sign Up'),
                      ),
                      Gap(20),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('Sign In Page'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
    );
  }
}
