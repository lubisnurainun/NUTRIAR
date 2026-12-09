import 'package:cloud_firestore/cloud_firestore.dart';

class ScanHistoryService {
  static final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  static Future<void> saveScan({
    required String userId,
    required String productName,
    required String servingSize,
    required double calories,
    required double fat,
    required double saturatedFat,
    required double protein,
    required double carbohydrate,
    required double sugar,
    required double fiber,
    required double sodium,
    required double cholesterol,
    required String recommendation,
    required String riskLevel,
    required String analysisReason,
  }) async {
    try {
      await _firestore.collection("scan_history").add({
        "userId": userId,
        "productName": productName,
        "servingSize": servingSize,

        "calories": calories,
        "fat": fat,
        "saturatedFat": saturatedFat,
        "protein": protein,
        "carbohydrate": carbohydrate,
        "sugar": sugar,
        "fiber": fiber,
        "sodium": sodium,
        "cholesterol": cholesterol,

        "recommendation": recommendation,
        "riskLevel": riskLevel,
        "analysisReason": analysisReason,

        "scanDate": FieldValue.serverTimestamp(),
      });

      print("SCAN HISTORY BERHASIL DISIMPAN");
    } catch (e) {
      print("SCAN HISTORY ERROR: $e");
    }
  }

  static Stream<QuerySnapshot> getHistory(String userId) {
  return _firestore
      .collection("scan_history")
      .where("userId", isEqualTo: userId)
      .orderBy("scanDate", descending: true)
      .snapshots();
      
}

static Stream<int> getTotalScan(String userId) {
  return FirebaseFirestore.instance
      .collection("scan_history")
      .where("userId", isEqualTo: userId)
      .snapshots()
      .map((snapshot) => snapshot.docs.length);
}
}
