import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  static final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  static Future<void> saveUser({
    required String name,
    required String gender,
    required int age,
    required double height,
    required double weight,
    required String disease,
  }) async {
    await _firestore.collection("users").add({
      "name": name,
      "gender": gender,
      "age": age,
      "height": height,
      "weight": weight,
      "disease": disease,
      "createdAt": FieldValue.serverTimestamp(),
    });
  }
}