// ignore_for_file: must_be_immutable, camel_case_types

import 'package:flutter/material.dart';

class customTextField extends StatelessWidget {
  var controller = TextEditingController();
  final String hintText;

  customTextField({
    super.key,
    required this.controller,
    required this.hintText,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(Icons.email),
      iconColor: Colors.red,

      tileColor: const Color.fromARGB(255, 180, 200, 217),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),

      title: TextField(
        obscureText: hintText == "Password" || hintText == "Confirm Password"
            ? true
            : false,
        cursorColor: Colors.red,
        controller: controller,
        decoration: InputDecoration(hintText: hintText),
      ),
    );
  }
}
