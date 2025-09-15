// import 'package:cofeebrew/screens/Signin.dart';
// import 'package:cofeebrew/screens/homepage.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';

// class Authwrapper extends StatelessWidget {
//   const Authwrapper({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return StreamBuilder<User?>(
//       stream: FirebaseAuth.instance.authStateChanges(),
//       builder: (context, snapshot) {
//         if (snapshot.connectionState == ConnectionState.waiting) {
//           return Center(child: CircularProgressIndicator());
//         }
//         if (snapshot.hasData) {
//           return homePage();
//         } else {
//           return Signin();
//         }
//       },
//     );
//   }
// }

// //import 'package:provider/provider.dart';
