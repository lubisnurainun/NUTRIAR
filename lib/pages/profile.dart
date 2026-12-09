import 'package:flutter/material.dart';
import 'editProfile_page.dart';
import 'home_screen.dart';
import 'welcome_page.dart';
import 'scan_page.dart';
import 'scan_history_page.dart';
import '../services/auth_services.dart';
import '../services/user_services.dart';
import 'login_page.dart';

class ProfilePage extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final double weight;
  final double height;
  final double calories;
  final List<String> diseases;

  const ProfilePage({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
    required this.calories,
    required this.diseases,
  });

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  // DATA PROFIL
  late String name;
  late String gender;
  late int age;
  late double weight;
  late double height;
  late double calories;
  late List<String> diseases;
  // INIT STATE
  @override
  void initState() {
    super.initState();

    name = widget.name;
    gender = widget.gender;
    age = widget.age;
    weight = widget.weight;
    height = widget.height;
    calories = widget.calories;
    diseases = widget.diseases;
  }

  // BMI
  double get bmi {
    final heightMeter = height / 100;
    return weight / (heightMeter * heightMeter);
  }

  // BMI CATEGORY
  String get bmiCategory {
    if (bmi < 18.5) return "Kurus";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Gemuk";
    return "Obesitas";
  }

  // BMI COLOR
  Color get bmiColor {
    if (bmi < 18.5) return Colors.orange;
    if (bmi < 25) return Colors.green;
    if (bmi < 30) return Colors.amber.shade700;
    return Colors.red;
  }

  // BUILD UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),

      // APP BAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,

        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },

          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Colors.black,
            size: 20,
          ),
        ),

        title: const Text(
          "Profil",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
      ),

      // BODY
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            // HEADER PROFILE
            _buildHeader(context),

            const SizedBox(height: 20),

            // DATA KESEHATAN
            _buildHealthCard(),

            const SizedBox(height: 20),

            // RIWAYAT PENYAKIT
            _buildDiseaseCard(),

            const SizedBox(height: 20),

            // PENGATURAN
            _buildSettingCard(),
          ],
        ),
      ),

      // BOTTOM NAVIGATION
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  void _showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text("Yakin ingin keluar dari aplikasi?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Batal"),
            ),
            TextButton(
              onPressed: () async {
                // Tutup dialog
                Navigator.pop(context);

                // Logout dari Firebase Authentication
                await AuthService.logout();

                // Hapus data lokal (SharedPreferences)
                await UserService.clearLocalData();

                // Pastikan widget masih aktif
                if (!mounted) return;

                // Kembali ke halaman Login
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
                );
              },
              child: const Text("Logout", style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }

  // HEADER PROFILE
  Widget _buildHeader(BuildContext context) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(22),

      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF66BB6A), Color(0xFF43A047)],

          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),

        borderRadius: BorderRadius.circular(28),

        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.25),
            blurRadius: 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          // ===============================================
          // AVATAR
          // ===============================================
          Container(
            padding: const EdgeInsets.all(3),

            decoration: BoxDecoration(
              shape: BoxShape.circle,

              border: Border.all(color: Colors.white, width: 2),
            ),

            child: const CircleAvatar(
              radius: 34,
              backgroundColor: Colors.white,

              child: Icon(Icons.person, size: 38, color: Color(0xFF43A047)),
            ),
          ),

          const SizedBox(width: 14),

          // ===============================================
          // USER INFO
          // ===============================================
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  "Usia $age tahun",

                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
              ],
            ),
          ),

          // ===============================================
          // BUTTON EDIT
          // ===============================================
          GestureDetector(
            onTap: () async {
              final result = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EditProfilePage(
                    name: name,
                    gender: gender,
                    age: age,
                    weight: weight,
                    height: height,
                    diseases: diseases,
                  ),
                ),
              );

              // =============================================
              // UPDATE DATA
              // =============================================

              if (result != null) {
                setState(() {
                  name = result["name"];
                  gender = result["gender"];
                  age = result["age"];
                  weight = result["weight"];
                  height = result["height"];

                  diseases = List<String>.from(result["diseases"]);
                });
              }
            },

            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(14),
              ),

              child: const Row(
                mainAxisSize: MainAxisSize.min,

                children: [
                  Icon(Icons.edit, color: Color(0xFF43A047), size: 18),

                  SizedBox(width: 6),

                  Text(
                    "Edit",

                    style: TextStyle(
                      color: Color(0xFF43A047),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // DATA KESEHATAN CARD
  Widget _buildHealthCard() {
    return _card(
      title: "Data Kesehatan",

      children: [
        _item("Berat Badan", "${weight.toStringAsFixed(0)} kg"),

        _item("Tinggi Badan", "${height.toStringAsFixed(0)} cm"),

        _item(
          "BMI / IMT",
          "${bmi.toStringAsFixed(1)} ($bmiCategory)",
          valueColor: bmiColor,
        ),

        _item("Kebutuhan Kalori", "${calories.toStringAsFixed(0)} kkal/hari"),
      ],
    );
  }

  // RIWAYAT PENYAKIT CARD
  Widget _buildDiseaseCard() {
    return _card(
      title: "Riwayat Penyakit",

      children: [
        if (diseases.isEmpty)
          Container(
            width: double.infinity,

            padding: const EdgeInsets.all(14),

            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(14),
            ),

            child: const Text(
              "Tidak ada riwayat penyakit",

              style: TextStyle(color: Colors.grey),
            ),
          )
        else
          Wrap(
            spacing: 8,
            runSpacing: 8,

            children: diseases.map((e) {
              return Chip(
                label: Text(e),

                backgroundColor: const Color(0xFFE8F5E9),

                labelStyle: const TextStyle(
                  color: Color(0xFF2E7D32),
                  fontWeight: FontWeight.w600,
                ),

                side: BorderSide.none,
              );
            }).toList(),
          ),
      ],
    );
  }

  Widget _buildSettingCard() {
    return _card(
      title: "Pengaturan Aplikasi",
      children: [
        _item("Total Scan Dilakukan", "0", showArrow: true),

        _item("Tentang Aplikasi", "", showArrow: true),

        // =========================
        // LOGOUT
        // =========================
        GestureDetector(
          onTap: () {
            _showLogoutDialog();
          },
          child: Container(
            margin: const EdgeInsets.only(top: 12),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.red.shade50,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              children: [
                Icon(Icons.logout, color: Colors.red, size: 18),
                SizedBox(width: 10),
                Expanded(
                  child: Text(
                    "Logout",
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                Icon(Icons.chevron_right, color: Colors.red),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // CARD REUSABLE
  Widget _card({required String title, required List<Widget> children}) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Colors.white,

        borderRadius: BorderRadius.circular(24),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Row(
            children: [
              const Icon(Icons.eco, color: Color(0xFF4CAF50)),

              const SizedBox(width: 8),

              Text(
                title,

                style: const TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

          ...children,
        ],
      ),
    );
  }

  // ITEM REUSABLE
  Widget _item(
    String title,
    String value, {
    bool showArrow = false,
    Color valueColor = Colors.black,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),

      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),

      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        children: [
          const Icon(Icons.favorite_border, size: 18, color: Colors.grey),

          const SizedBox(width: 10),

          Expanded(child: Text(title, style: const TextStyle(fontSize: 14))),

          if (value.isNotEmpty)
            Text(
              value,

              style: TextStyle(fontWeight: FontWeight.w600, color: valueColor),
            ),

          if (showArrow) const Icon(Icons.chevron_right, color: Colors.grey),
        ],
      ),
    );
  }

  // BOTTOM NAVIGATION
  Widget _buildBottomNav() {
    return BottomNavigationBar(
      currentIndex: 3,

      selectedItemColor: const Color(0xFF43A047),
      unselectedItemColor: Colors.grey,

      type: BottomNavigationBarType.fixed,

      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home_outlined),
          activeIcon: Icon(Icons.home),
          label: "Beranda",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.qr_code_scanner_outlined),
          activeIcon: Icon(Icons.qr_code_scanner),
          label: "Scan",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.history_outlined),
          activeIcon: Icon(Icons.history),
          label: "Riwayat",
        ),

        BottomNavigationBarItem(
          icon: Icon(Icons.person_outline),
          activeIcon: Icon(Icons.person),
          label: "Profil",
        ),
      ],

      onTap: (index) {
        // =====================================
        // KE HALAMAN BERANDA
        // =====================================
        switch (index) {
          case 0:
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(
                builder: (context) => HomeScreen(
                  name: name,
                  gender: gender,
                  age: age,
                  weight: weight,
                  height: height,
                  bmi: bmi,
                  dailyCalories: calories,
                  bmiCategory: bmiCategory,
                  diseases: diseases,
                ),
              ),
            );
            break; // sudah di home
          case 1:
            // Navigator.pushReplacement(
            //   context,
            //   MaterialPageRoute(
            //     builder: (context) => ScanPage(
            //       name: name,
            //       gender: gender,
            //       age: age,
            //       weight: weight,
            //       height: height,
            //       bmi: bmi,
            //       dailyCalories: calories,
            //       bmiCategory: bmiCategory,
            //       diseases: diseases,
            //     ),
            //   ),
            // );
            break;
          case 2:
            // Navigator.push ke HistoryScreen
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const ScanHistoryPage()),
            );
            break;
          case 3:
            // or.push ke ProfileScreen
            break;
        }
      },
    );
  }
}
