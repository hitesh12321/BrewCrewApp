import 'package:cloud_firestore/cloud_firestore.dart';

class DataBaseService {
  final String uid;

  DataBaseService({required this.uid});

  final CollectionReference BrewCollection = FirebaseFirestore.instance
      .collection("Brews");

  Future<void> updateUserData(String suger, String name, int Strength) async {
    try {
      await BrewCollection.doc(uid).set({
        "name": name,
        "suger": suger,
        "Strength": Strength,
        "createdAt": FieldValue.serverTimestamp(),
      });
      print("Document successfully written!");
    } catch (e) {
      print("Error writing document: $e");
      rethrow; // Re-throw the error so it can be handled upstream
    }
  }
}
