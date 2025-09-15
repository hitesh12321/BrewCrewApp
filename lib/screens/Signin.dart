// ignore_for_file: file_names, unused_element, unnecessary_null_comparison, use_build_context_synchronously

import 'package:cofeebrew/services/authentication/AuthFunction.dart';
import 'package:cofeebrew/customWidgets/snackBar.dart';

import 'package:cofeebrew/customWidgets/textfield.dart';
import 'package:cofeebrew/screens/forgetPassword.dart';
import 'package:cofeebrew/screens/homepage.dart';
import 'package:cofeebrew/screens/signup.dart';
import 'package:cofeebrew/services/database/database.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

class Signin extends StatefulWidget {
  const Signin({super.key});

  @override
  State<Signin> createState() => _SigninState();
}

class _SigninState extends State<Signin> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  Authentication auth = Authentication();

  bool isLoading = false;
  Future<void> _loginAnon() async {
    setState(() {
      isLoading = true;
    });
    // Navigator.pushReplacement(
    //   context,
    //   MaterialPageRoute(builder: (context) => homePage()),
    // );
    try {
      final user = await auth.loginAnon();
      if (user != null) {
        CustomSnackBar.showSnackBar(
          context,
          "Anonymous Login Successful   ${user.uid}",
        );

        try {
          await DataBaseService(
            uid: user.uid,
          ).updateUserData("0", "manas", 100);
          print("Database operation completed successfully");
        } catch (e) {
          print("Database error: $e");
          CustomSnackBar.showSnackBar(context, "Database error: $e");
          // Don't navigate if there was a database error
          return;
        }

        // Only navigate if everything was successful
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => homePage()),
        );
      } else {
        CustomSnackBar.showSnackBar(context, "Anonymous login failed   ");
      }
    } catch (e) {
      CustomSnackBar.showSnackBar(context, "Error during anonymous login");
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  Future<void> login(String email, String password) async {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');

    if (email.isEmpty || password.isEmpty) {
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
    setState(() {
      isLoading = true;
    });
    try {
      final user = await auth.Signin(email, password);
      if (user != null) {
        CustomSnackBar.showSnackBar(
          context,
          "Login Successful   User Id :: ${user.uid}",
        );
        try {
          await DataBaseService(
            uid: user.uid,
          ).updateUserData("0", "manas", 100);
          print("Database operation completed successfully");
        } catch (e) {
          print("Database error: $e");
          CustomSnackBar.showSnackBar(context, "Database error: $e");
          // Don't navigate if there was a database error
          return;
        }

        // Only navigate if everything was successful
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => homePage()),
        );
      }
    } on FirebaseAuthException catch (ex) {
      if (ex.code == 'user-not-found') {
        CustomSnackBar.showSnackBar(context, "No user found for that email");
      } else if (ex.code == 'wrong-password') {
        CustomSnackBar.showSnackBar(context, "enter correct password");
      }
      if (ex.code == 'invalid-email') {
        CustomSnackBar.showSnackBar(context, "enter a valid email format");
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
        title: Text("SignIn Page"),
        centerTitle: true,
        backgroundColor: Colors.blueGrey,
      ),

      body: isLoading
          ? Center(child: CircularProgressIndicator())
          : Center(
              child: Card(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: customTextField(
                        controller: emailController,
                        hintText: 'Email',
                      ),
                    ),
                    Gap(10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 25),
                      child: customTextField(
                        controller: passwordController,
                        hintText: 'Password',
                      ),
                    ),
                    Gap(30),
                    Padding(
                      padding: const EdgeInsets.all(4),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,

                        children: [
                          ElevatedButton(
                            onPressed: () {
                              _loginAnon();
                            },
                            child: Text('Sign In Anon'),
                          ),
                          Gap(10),
                          ElevatedButton(
                            onPressed: () {
                              login(
                                emailController.text,
                                passwordController.text,
                              );
                            },
                            child: Text('Sign In'),
                          ),
                          Gap(10),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => forgetPassword(),
                                ),
                              );
                            },
                            child: Text("Forget Password"),
                          ),
                        ],
                      ),
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Center(child: Text("Don't have an account?")),
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => SignupPage(),
                              ),
                            );
                          },
                          child: Text("Sign Up"),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}
