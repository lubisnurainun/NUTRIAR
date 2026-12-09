import 'package:flutter/material.dart';
import 'profile.dart';
import 'scan_page.dart';
import 'scan_history_page.dart';

class HomeScreen extends StatelessWidget {
  final String name;
  final String gender;
  final int age;
  final double weight;
  final double height;
  final double bmi;
  final double dailyCalories;
  final String bmiCategory;
  final List<String> diseases;

  const HomeScreen({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
    required this.bmi,
    required this.dailyCalories,
    required this.bmiCategory,
    required this.diseases,
  });

  //Salam berdasarkan jam
  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 11) return "Selamat Pagi";
    if (hour < 15) return "Selamat Siang";
    if (hour < 18) return "Selamat Sore";
    return "Selamat Malam";
  }

  //Warna badge IMT
  Color get bmiColor {
    if (bmiCategory == "Normal") return Colors.green;
    if (bmiCategory == "Berat Badan Kurang") return Colors.orange;
    if (bmiCategory == "Berat Badan Berlebih") return Colors.yellow.shade700;
    return Colors.red;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7F9),

      body: SafeArea(
        child: Column(
          children: [
            //HEADER
            _buildHeader(),

            // 📜 BODY SCROLLABLE
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),

                    // RINGKASAN GIZI
                    _buildSummaryCard(),

                    const SizedBox(height: 24),

                    // RIWAYAT
                    _buildHistorySection(context),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

      //  BOTTOM NAV
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  // HEADER
  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 4, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          // Logo
          Image.asset('assets/logo_remove.png', height: 36),
          const Spacer(),
          // Salam + nama
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                "$greeting,",
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
            ],
          ),

          const SizedBox(width: 10),

          // Avatar
          const CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFF4CAF50),
            child: Icon(Icons.person, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }

  //  CARD RINGKASAN GIZI
  Widget _buildSummaryCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF4CAF50),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.green.withOpacity(0.3),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Ringkasan Gizi Anda",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 16),

          // 3 Info Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Umur
              _summaryItem(
                icon: Icons.cake_outlined,
                label: "Umur",
                value: "$age tahun",
              ),

              // Divider
              Container(height: 40, width: 1, color: Colors.white38),

              // IMT
              _summaryItem(
                icon: Icons.monitor_weight_outlined,
                label: "IMT",
                value: bmi.toStringAsFixed(1),
                badge: bmiCategory,
                badgeColor: bmiColor,
              ),

              // Divider
              Container(height: 40, width: 1, color: Colors.white38),

              // Kebutuhan Energi
              _summaryItem(
                icon: Icons.local_fire_department_outlined,
                label: "Kebutuhan Energi",
                value: "${dailyCalories.toStringAsFixed(0)} kkal",
              ),
            ],
          ),

          const SizedBox(height: 16),

          // Tombol Periksa Riwayat
          GestureDetector(
            onTap: () {
              // TODO: navigate ke HistoryScreen
            },
            child: Row(
              children: const [
                Text(
                  "Periksa riwayat",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 13,
                    decoration: TextDecoration.underline,
                    decorationColor: Colors.white,
                  ),
                ),
                SizedBox(width: 4),
                Icon(Icons.arrow_forward_ios, color: Colors.white, size: 12),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 📦 SUMMARY ITEM
  Widget _summaryItem({
    required IconData icon,
    required String label,
    required String value,
    String? badge,
    Color? badgeColor,
  }) {
    return Column(
      children: [
        Icon(icon, color: Colors.white, size: 22),
        const SizedBox(height: 6),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 11),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 13,
          ),
        ),

        // Badge IMT (Normal/Kurus/dll)
        if (badge != null) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: badgeColor ?? Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              badge,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ],
    );
  }

  // 📋 SECTION RIWAYAT
  Widget _buildHistorySection(BuildContext context) {
    // TODO: ganti dengan data dari SQLite
    final bool hasHistory = false;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          "Riwayat",
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 12),

        hasHistory ? _buildHistoryList() : _buildEmptyHistory(context),
      ],
    );
  }

  // EMPTY STATE
  Widget _buildEmptyHistory(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(Icons.qr_code_scanner, size: 60, color: Colors.grey.shade300),
          const SizedBox(height: 12),
          const Text(
            "Belum ada riwayat",
            style: TextStyle(color: Colors.grey, fontSize: 15),
          ),
          const SizedBox(height: 6),
          const Text(
            "Scan produk untuk melihat informasi gizi",
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.grey, fontSize: 12),
          ),
          const SizedBox(height: 16),
          ElevatedButton.icon(
            onPressed: () {
              // navigate ke ScanScreen
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) =>
                      const ScanPage(), // Pastikan nama class halaman tujuanmu sudah benar
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF4CAF50),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            icon: const Icon(Icons.camera_alt, color: Colors.white, size: 18),
            label: const Text(
              "Scan Sekarang",
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
    );
  }

  //  HISTORY LIST (nanti dari SQLite)
  Widget _buildHistoryList() {
    return const SizedBox(); // TODO: isi dari SQLite
  }

  // 🔻 BOTTOM NAVIGATION BAR
  Widget _buildBottomNav(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 8,
            offset: Offset(0, -2),
          ),
        ],
      ),
      child: BottomNavigationBar(
        backgroundColor: Colors.white,
        selectedItemColor: const Color(0xFF4CAF50),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        currentIndex: 0, // Beranda aktif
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
          // TODO: navigasi ke halaman lain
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
                    dailyCalories: dailyCalories,
                    bmiCategory: bmiCategory,
                    diseases: diseases,
                  ),
                ),
              );
              break; // sudah di home
            case 1:
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ScanPage()),
              );
              break;
            case 2:
              // Navigator.push ke HistoryScreen
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const ScanHistoryPage()),
              );
              break;
            case 3:
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfilePage(
                    name: name,
                    gender: gender,
                    age: age,
                    weight: weight,
                    height: height,
                    calories: dailyCalories,
                    diseases: diseases,
                  ),
                ),
              ); //navigator.push ke ProfileScreen
              break;
          }
        },
      ),
    );
  }
}
