// import 'package:flutter/material.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// import 'firebase_options.dart';
// import 'pages/intro_page.dart';
// import 'pages/home_screen.dart';
// import 'services/user_services.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized(); // Inisialisasi Flutter

//   await Firebase.initializeApp(
//     options: DefaultFirebaseOptions.currentPlatform,
//   ); // Inisialisasi Firebase

//   runApp(const MyApp()); // Menjalankan aplikasi
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   Future<Widget> _getStartPage() async {
//     final user =
//         FirebaseAuth.instance.currentUser; // Mengambil user yang sedang login

//     if (user != null) {
//       final name =
//           await UserService.getName() ?? ""; // Mengambil nama pengguna

//       final gender =
//           await UserService.getGender() ?? ""; // Mengambil jenis kelamin

//       final age =
//           await UserService.getAge() ?? 0; // Mengambil umur pengguna

//       final weight =
//           await UserService.getWeight() ?? 0; // Mengambil berat badan

//       final height =
//           await UserService.getHeight() ?? 0; // Mengambil tinggi badan

//       final disease =
//           await UserService.getDisease() ?? ""; // Mengambil riwayat penyakit

//       double bmi = 0; // Variabel BMI

//       if (height > 0) {
//         bmi = weight /
//             ((height / 100) * (height / 100)); // Menghitung BMI
//       }

//       String bmiCategory = ""; // Variabel kategori BMI

//       if (bmi < 18.5) {
//         bmiCategory = "Kurus";
//       } else if (bmi < 25) {
//         bmiCategory = "Normal";
//       } else if (bmi < 30) {
//         bmiCategory = "Gemuk";
//       } else {
//         bmiCategory = "Obesitas";
//       }

//       double dailyCalories = 0; // Variabel kebutuhan kalori harian

//       if (gender == "Laki-laki") {
//         dailyCalories =
//             (10 * weight) +
//             (6.25 * height) -
//             (5 * age) +
//             5; // Rumus BMR pria
//       } else {
//         dailyCalories =
//             (10 * weight) +
//             (6.25 * height) -
//             (5 * age) -
//             161; // Rumus BMR wanita
//       }

//       return HomeScreen(
//         name: name, // Mengirim nama ke HomeScreen
//         gender: gender, // Mengirim gender ke HomeScreen
//         age: age, // Mengirim umur ke HomeScreen
//         weight: weight, // Mengirim berat badan ke HomeScreen
//         height: height, // Mengirim tinggi badan ke HomeScreen
//         bmi: bmi, // Mengirim BMI ke HomeScreen
//         dailyCalories: dailyCalories, // Mengirim kebutuhan kalori harian
//         bmiCategory: bmiCategory, // Mengirim kategori BMI
//         diseases: disease.isEmpty
//             ? []
//             : disease.split(","), // Mengubah string penyakit menjadi list
//       );
//     }

//     return IntroPage(); // Jika belum login tampilkan IntroPage
//   }

//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false, // Menghilangkan banner debug

//       theme: ThemeData(
//         colorScheme: ColorScheme.fromSeed(
//           seedColor: const Color.fromARGB(
//             255,
//             20,
//             213,
//             84,
//           ), // Warna utama aplikasi
//         ),
//       ),

//       home: FutureBuilder<Widget>(
//         future: _getStartPage(), // Menentukan halaman awal aplikasi

//         builder: (context, snapshot) {
//           if (!snapshot.hasData) {
//             return const Scaffold(
//               body: Center(
//                 child:
//                     CircularProgressIndicator(), // Loading saat mengecek login
//               ),
//             );
//           }

//           return snapshot.data!; // Menampilkan halaman hasil pengecekan
//         },
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'firebase_options.dart';
import 'pages/intro_page.dart';
import 'pages/home_screen.dart';
import 'services/user_services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  Future<Widget> _getStartPage() async {
    final user = FirebaseAuth.instance.currentUser;

    // ==========================
    // USER SUDAH LOGIN
    // ==========================

    if (user != null) {
      // Ambil ulang data profil dari Firestore
      // lalu simpan ke SharedPreferences
      await UserService.loadUserFromFirestore();

      final name = await UserService.getName() ?? "";
      final gender = await UserService.getGender() ?? "";
      final age = await UserService.getAge() ?? 0;
      final weight = await UserService.getWeight() ?? 0;
      final height = await UserService.getHeight() ?? 0;
      final disease = await UserService.getDisease() ?? "";

      // ==========================
      // HITUNG BMI
      // ==========================

      double bmi = 0;

      if (height > 0) {
        bmi = weight / ((height / 100) * (height / 100));
      }

      // ==========================
      // KATEGORI BMI
      // ==========================

      String bmiCategory = "";

      if (bmi < 18.5) {
        bmiCategory = "Kurus";
      } else if (bmi < 25) {
        bmiCategory = "Normal";
      } else if (bmi < 30) {
        bmiCategory = "Gemuk";
      } else {
        bmiCategory = "Obesitas";
      }

      // ==========================
      // HITUNG BMR
      // ==========================

      double dailyCalories = 0;

      if (gender == "Laki-laki") {
        dailyCalories =
            (10 * weight) +
            (6.25 * height) -
            (5 * age) +
            5;
      } else {
        dailyCalories =
            (10 * weight) +
            (6.25 * height) -
            (5 * age) -
            161;
      }

      // ==========================
      // MASUK KE HOME
      // ==========================

      return HomeScreen(
        name: name,
        gender: gender,
        age: age,
        weight: weight,
        height: height,
        bmi: bmi,
        dailyCalories: dailyCalories,
        bmiCategory: bmiCategory,
        diseases: disease.isEmpty
            ? []
            : disease.split(","),
      );
    }

    // ==========================
    // BELUM LOGIN
    // ==========================

    return IntroPage();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF14D554),
        ),
      ),

      home: FutureBuilder<Widget>(
        future: _getStartPage(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Scaffold(
              body: Center(
                child: CircularProgressIndicator(),
              ),
            );
          }

          return snapshot.data!;
        },
      ),
    );
  }
}