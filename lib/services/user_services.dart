// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:cloud_firestore/cloud_firestore.dart';

// // class UserService {
// //   static const String nameKey = 'name';
// //   static const String genderKey = 'gender';
// //   static const String ageKey = 'age';
// //   static const String heightKey = 'height';
// //   static const String weightKey = 'weight';
// //   static const String diseaseKey = 'disease';

// // // SAVE USER
// // static Future<void> saveUser({
// //   required String name,
// //   required String gender,
// //   required int age,
// //   required double height,
// //   required double weight,
// //   required String disease,
// // }) async {

// //   
// //   // 1. SIMPAN KE HP (SharedPreferences)
// //   

// //   final prefs = await SharedPreferences.getInstance(); // mengambil penyimpanan lokal hp

// //   await prefs.setString(nameKey, name);
// //   await prefs.setString(genderKey, gender);
// //   await prefs.setInt(ageKey, age);
// //   await prefs.setDouble(heightKey, height);
// //   await prefs.setDouble(weightKey, weight);
// //   await prefs.setString(diseaseKey, disease);

// //   print("SharedPreferences berhasil");

// //   
// //   // 2. SIMPAN KE FIRESTORE
// //   
// //       try {
// //         final docRef = await FirebaseFirestore.instance
// //             .collection("users")
// //             .add({
// //           "name": name,
// //           "gender": gender,
// //           "age": age,
// //           "height": height,
// //           "weight": weight,
// //           "disease": disease,
// //           "createdAt": FieldValue.serverTimestamp(),
// //         });

// //         print("SUCCESS ID: ${docRef.id}");
// //       } catch (e) {
// //         print("ERROR FIRESTORE: $e");
// //       }
// // }
// //   // GET

// //   static Future<String?> getName() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getString(nameKey);
// //   }

// //   static Future<String?> getGender() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getString(genderKey);
// //   }

// //   static Future<int?> getAge() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getInt(ageKey);
// //   }

// //   static Future<double?> getHeight() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getDouble(heightKey);
// //   }

// //   static Future<double?> getWeight() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getDouble(weightKey);
// //   }

// //   static Future<String?> getDisease() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getString(diseaseKey);
// //   }

// //   // CEK USER SUDAH ADA

// //   static Future<bool> hasUser() async {
// //     final prefs = await SharedPreferences.getInstance();

// //     return prefs.containsKey(nameKey);
// //   }

// //   // HAPUS USER

// //   static Future<void> clearUser() async {
// //     final prefs = await SharedPreferences.getInstance();

// //     await prefs.clear();
// //   }
// // }

// // import 'package:shared_preferences/shared_preferences.dart';
// // import 'package:cloud_firestore/cloud_firestore.dart';

// // class UserService {
// //   static const String userIdKey = 'userId';

// //   static const String nameKey = 'name';
// //   static const String genderKey = 'gender';
// //   static const String ageKey = 'age';
// //   static const String heightKey = 'height';
// //   static const String weightKey = 'weight';
// //   static const String diseaseKey = 'disease';

// //   
// //   // SAVE USER (CREATE FIRST TIME)
// //   
// //   static Future<String?> saveUser({
// //     required String name,
// //     required String gender,
// //     required int age,
// //     required double height,
// //     required double weight,
// //     required String disease,
// //   }) async {
// //     try {
// //       final prefs = await SharedPreferences.getInstance();

// //       // SIMPAN LOKAL
// //       await prefs.setString(nameKey, name);
// //       await prefs.setString(genderKey, gender);
// //       await prefs.setInt(ageKey, age);
// //       await prefs.setDouble(heightKey, height);
// //       await prefs.setDouble(weightKey, weight);
// //       await prefs.setString(diseaseKey, disease);

// //       print("SharedPreferences berhasil");

// //       // SIMPAN FIRESTORE
// //       final docRef = await FirebaseFirestore.instance
// //           .collection("users")
// //           .add({
// //         "name": name,
// //         "gender": gender,
// //         "age": age,
// //         "height": height,
// //         "weight": weight,
// //         "disease": disease,
// //         "createdAt": FieldValue.serverTimestamp(),
// //       });

// //       // SIMPAN USER ID
// //       await prefs.setString(userIdKey, docRef.id);

// //       print("Firestore SUCCESS ID: ${docRef.id}");

// //       return docRef.id;
// //     } catch (e) {
// //       print("SAVE ERROR: $e");
// //       return null;
// //     }
// //   }

// //   
// //   // UPDATE USER (INI YANG FIX UTAMA)
// //   
// //   static Future<void> updateUser({
// //     required String userId,
// //     required String name,
// //     required String gender,
// //     required int age,
// //     required double height,
// //     required double weight,
// //     required String disease,
// //   }) async {
// //     try {
// //       final prefs = await SharedPreferences.getInstance();

// //       // UPDATE LOCAL
// //       await prefs.setString(nameKey, name);
// //       await prefs.setString(genderKey, gender);
// //       await prefs.setInt(ageKey, age);
// //       await prefs.setDouble(heightKey, height);
// //       await prefs.setDouble(weightKey, weight);
// //       await prefs.setString(diseaseKey, disease);

// //       // UPDATE FIRESTORE (TIDAK BUAT DATA BARU LAGI)
// //       await FirebaseFirestore.instance
// //           .collection("users")
// //           .doc(userId)
// //           .update({
// //         "name": name,
// //         "gender": gender,
// //         "age": age,
// //         "height": height,
// //         "weight": weight,
// //         "disease": disease,
// //       });

// //       print("UPDATE SUCCESS");
// //     } catch (e) {
// //       print("UPDATE ERROR: $e");
// //     }
// //   }

// //   
// //   // GET USER ID
// //   
// //   static Future<String?> getUserId() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getString(userIdKey);
// //   }

// //   
// //   // GET DATA LOKAL
// //   
// //   static Future<String?> getName() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getString(nameKey);
// //   }

// //   static Future<String?> getGender() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getString(genderKey);
// //   }

// //   static Future<int?> getAge() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getInt(ageKey);
// //   }

// //   static Future<double?> getHeight() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getDouble(heightKey);
// //   }

// //   static Future<double?> getWeight() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getDouble(weightKey);
// //   }

// //   static Future<String?> getDisease() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.getString(diseaseKey);
// //   }

// //   
// //   // CEK USER ADA
// //   
// //   static Future<bool> hasUser() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     return prefs.containsKey(nameKey);
// //   }

// //   
// //   // LOGOUT / CLEAR DATA
// //   
// //   static Future<void> clearUser() async {
// //     final prefs = await SharedPreferences.getInstance();
// //     await prefs.clear();
// //   }
// // }

// import 'package:shared_preferences/shared_preferences.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';

// class UserService {
  
//   // KEY LOCAL STORAGE
  
//   static const String userIdKey = 'userId';
//   static const String nameKey = 'name';
//   static const String genderKey = 'gender';
//   static const String ageKey = 'age';
//   static const String heightKey = 'height';
//   static const String weightKey = 'weight';
//   static const String diseaseKey = 'disease';

  
//   // CREATE USER (FIRST TIME ONLY)
  
//   static Future<String?> saveUser({
//     required String name,
//     required String gender,
//     required int age,
//     required double height,
//     required double weight,
//     required String disease,
//   }) async {
//     try {
//       final prefs = await SharedPreferences.getInstance();

//       // SIMPAN LOCAL
//       await prefs.setString(nameKey, name);
//       await prefs.setString(genderKey, gender);
//       await prefs.setInt(ageKey, age);
//       await prefs.setDouble(heightKey, height);
//       await prefs.setDouble(weightKey, weight);
//       await prefs.setString(diseaseKey, disease);

      
//       // FIRESTORE - PAKAI DOC ID AUTO
      
//       final docRef = FirebaseFirestore.instance.collection("users").doc();

//       await docRef.set({
//         "name": name,
//         "gender": gender,
//         "age": age,
//         "height": height,
//         "weight": weight,
//         "disease": disease,
//         "createdAt": FieldValue.serverTimestamp(),
//       });

//       // SIMPAN USER ID
//       await prefs.setString(userIdKey, docRef.id);

//       print("USER CREATED ID: ${docRef.id}");

//       return docRef.id;
//     } catch (e) {
//       print("SAVE ERROR: $e");
//       return null;
//     }
//   }

  
//   // UPDATE USER (FIXED - TIDAK DUPLICATE DATA)
  
//   static Future<void> updateUser({
//     required String? userId,
//     required String name,
//     required String gender,
//     required int age,
//     required double height,
//     required double weight,
//     required String disease,
//   }) async {
//     try {
//       if (userId == null || userId.isEmpty) {
//         throw Exception("User ID tidak ditemukan");
//       }

//       final prefs = await SharedPreferences.getInstance();

//       // UPDATE LOCAL
//       await prefs.setString(nameKey, name);
//       await prefs.setString(genderKey, gender);
//       await prefs.setInt(ageKey, age);
//       await prefs.setDouble(heightKey, height);
//       await prefs.setDouble(weightKey, weight);
//       await prefs.setString(diseaseKey, disease);

      
//       // UPDATE FIRESTORE (FIX: pakai doc userId)
      
//       await FirebaseFirestore.instance.collection("users").doc(userId).update({
//         "name": name,
//         "gender": gender,
//         "age": age,
//         "height": height,
//         "weight": weight,
//         "disease": disease,
//       });

//       print("UPDATE SUCCESS");
//     } catch (e) {
//       print("UPDATE ERROR:");
//       print(e);
//     }
//   }

  
//   // GET USER ID
  
//   static Future<String?> getUserId() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString(userIdKey);
//   }

  
//   // GET LOCAL DATA
  
//   static Future<String?> getName() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString(nameKey);
//   }

//   static Future<String?> getGender() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString(genderKey);
//   }

//   static Future<int?> getAge() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getInt(ageKey);
//   }

//   static Future<double?> getHeight() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getDouble(heightKey);
//   }

//   static Future<double?> getWeight() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getDouble(weightKey);
//   }

//   static Future<String?> getDisease() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.getString(diseaseKey);
//   }

  
//   // CEK USER ADA
  
//   static Future<bool> hasUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     return prefs.containsKey(nameKey);
//   }

  
//   // LOGOUT
  
//   static Future<void> clearUser() async {
//     final prefs = await SharedPreferences.getInstance();
//     await prefs.clear();
//   }
// }


import 'package:shared_preferences/shared_preferences.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserService {

  // ==========================
  // KEY LOCAL STORAGE
  // ==========================

  static const String userIdKey = 'userId';
  static const String nameKey = 'name';
  static const String genderKey = 'gender';
  static const String ageKey = 'age';
  static const String heightKey = 'height';
  static const String weightKey = 'weight';
  static const String diseaseKey = 'disease';

  // ==========================
  // SAVE USER
  // ==========================

  static Future<String?> saveUser({
    required String name,
    required String gender,
    required int age,
    required double height,
    required double weight,
    required String disease,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance(); // Ambil SharedPreferences

      final uid =
          FirebaseAuth.instance.currentUser!.uid; // UID dari Firebase Auth

      // ==========================
      // SIMPAN LOCAL
      // ==========================

      await prefs.setString(nameKey, name);
      await prefs.setString(genderKey, gender);
      await prefs.setInt(ageKey, age);
      await prefs.setDouble(heightKey, height);
      await prefs.setDouble(weightKey, weight);
      await prefs.setString(diseaseKey, disease);

      await prefs.setString(userIdKey, uid);

      // ==========================
      // SIMPAN FIRESTORE
      // ==========================

      await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .set({
        "name": name,
        "gender": gender,
        "age": age,
        "height": height,
        "weight": weight,
        "disease": disease,
        "email": FirebaseAuth.instance.currentUser?.email,
        "createdAt": FieldValue.serverTimestamp(),
      });

      print("USER SAVED : $uid");

      return uid;
    } catch (e) {
      print("SAVE ERROR : $e");
      return null;
    }
  }

  // ==========================
  // UPDATE USER
  // ==========================

  static Future<void> updateUser({
    required String? userId,
    required String name,
    required String gender,
    required int age,
    required double height,
    required double weight,
    required String disease,
  }) async {
    try {
      if (userId == null || userId.isEmpty) {
        throw Exception("User ID tidak ditemukan");
      }

      final prefs = await SharedPreferences.getInstance();

      // Update local

      await prefs.setString(nameKey, name);
      await prefs.setString(genderKey, gender);
      await prefs.setInt(ageKey, age);
      await prefs.setDouble(heightKey, height);
      await prefs.setDouble(weightKey, weight);
      await prefs.setString(diseaseKey, disease);

      // Update Firestore

      await FirebaseFirestore.instance
          .collection("users")
          .doc(userId)
          .update({
        "name": name,
        "gender": gender,
        "age": age,
        "height": height,
        "weight": weight,
        "disease": disease,
      });

      print("UPDATE SUCCESS");
    } catch (e) {
      print("UPDATE ERROR : $e");
    }
  }

  // ==========================
  // LOAD DATA DARI FIRESTORE
  // ==========================

  static Future<void> loadUserFromFirestore() async {
    try {
      final uid =
          FirebaseAuth.instance.currentUser?.uid;

      if (uid == null) return;

      final doc = await FirebaseFirestore.instance
          .collection("users")
          .doc(uid)
          .get();

      if (!doc.exists) return;

      final data = doc.data();

      final prefs = await SharedPreferences.getInstance();

      await prefs.setString(
        nameKey,
        data?["name"] ?? "",
      );

      await prefs.setString(
        genderKey,
        data?["gender"] ?? "",
      );

      await prefs.setInt(
        ageKey,
        data?["age"] ?? 0,
      );

      await prefs.setDouble(
        heightKey,
        (data?["height"] ?? 0).toDouble(),
      );

      await prefs.setDouble(
        weightKey,
        (data?["weight"] ?? 0).toDouble(),
      );

      await prefs.setString(
        diseaseKey,
        data?["disease"] ?? "",
      );

      await prefs.setString(
        userIdKey,
        uid,
      );

      print("LOAD USER SUCCESS");
    } catch (e) {
      print("LOAD USER ERROR : $e");
    }
  }

  // ==========================
  // GET USER ID
  // ==========================

  static Future<String?> getUserId() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(userIdKey);
  }

  // ==========================
  // GET DATA LOCAL
  // ==========================

  static Future<String?> getName() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(nameKey);
  }

  static Future<String?> getGender() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(genderKey);
  }

  static Future<int?> getAge() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getInt(ageKey);
  }

  static Future<double?> getHeight() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getDouble(heightKey);
  }

  static Future<double?> getWeight() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getDouble(weightKey);
  }

  static Future<String?> getDisease() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString(diseaseKey);
  }

  // ==========================
  // CEK DATA PROFIL SUDAH ADA
  // ==========================

  static Future<bool> hasUser() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.containsKey(nameKey);
  }

  // ==========================
  // LOGOUT
  // ==========================

  static Future<void> logout() async {
    await FirebaseAuth.instance.signOut(); // Logout Firebase
  }

  // ==========================
  // HAPUS DATA LOCAL
  // ==========================

  static Future<void> clearLocalData() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }
}