import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/scan_history_service.dart';
import '../services/user_services.dart';
import 'detail_history_page.dart';
import '../nutrition_converter.dart';

class ScanHistoryPage extends StatefulWidget {
  const ScanHistoryPage({super.key});

  @override
  State<ScanHistoryPage> createState() => _ScanHistoryPageState();
}

class _ScanHistoryPageState extends State<ScanHistoryPage> {
  String? userId;

  @override
  void initState() {
    super.initState();
    loadUser();
  }

  Future<void> loadUser() async {
    userId = await UserService.getUserId();

    print("USER ID HISTORY: $userId");
    if (mounted) {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFA),
      // Menghilangkan AppBar standar agar background hijau bisa melengkung kustom
      body: SafeArea(
        top: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HEADER DENGAN BACKGROUND HIJAU
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: 160,
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0F8A4B),
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(24),
                      bottomRight: Radius.circular(24),
                    ),
                  ),
                  // Tombol Back & Tulisan Judul sejajar di sini
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2, left: 8, right: 8),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        IconButton(
                          icon: const Icon(
                            Icons.arrow_back,
                            color: Colors.white,
                            size: 26,
                          ),
                          onPressed: () {
                            Navigator.pop(
                              context,
                            ); // Aksi kembali ke halaman sebelumnya
                          },
                        ),
                        const Expanded(
                          child: Text(
                            "Riwayat Scan",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 32,
                        ), // Penyeimbang ruang di sisi kanan
                      ],
                    ),
                  ),
                ),

                // TOTAL SCAN CARD (Melayang)
                Positioned(
                  top: 110,
                  left: 16,
                  right: 16,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.05),
                          blurRadius: 10,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        // Icon Container
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7CD959),
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: const Icon(
                            Icons.assignment_outlined,
                            color: Colors.white,
                            size: 36,
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Text Info
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Total Scan",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black87,
                              ),
                            ),
                            const SizedBox(height: 4),

                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                StreamBuilder<int>(
                                  stream: ScanHistoryService.getTotalScan(
                                    userId!,
                                  ),
                                  builder: (context, snapshot) {
                                    final total = snapshot.data ?? 0;

                                    return Text(
                                      "$total",
                                      style: const TextStyle(
                                        fontSize: 28,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF0F8A4B),
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(width: 6),
                                Text(
                                  "Produk pernah dipindai",
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Colors.grey.shade600,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 80), // Jarak space untuk card yang melayang
            // JUDUL RIWAYAT TERBARU
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                "Riwayat Terbaru",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: userId == null
                  ? const Center(child: CircularProgressIndicator())
                  : StreamBuilder<QuerySnapshot>(
                      stream: ScanHistoryService.getHistory(userId!),
                      builder: (context, snapshot) {
                        if (snapshot.connectionState ==
                            ConnectionState.waiting) {
                          return const Center(
                            child: CircularProgressIndicator(),
                          );
                        }

                        if (snapshot.hasError) {
                          return const Center(
                            child: Text("Gagal memuat riwayat"),
                          );
                        }

                        if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                          return const Center(
                            child: Text("Belum ada riwayat scan"),
                          );
                        }

                        final docs = snapshot.data!.docs;

                        return ListView.builder(
                          padding: const EdgeInsets.symmetric(horizontal: 16),
                          itemCount: docs.length,
                          itemBuilder: (context, index) {
                            final data =
                                docs[index].data() as Map<String, dynamic>;

                            final Timestamp? scanDate = data["scanDate"];

                            final date = scanDate != null
                                ? "${scanDate.toDate().day}/${scanDate.toDate().month}/${scanDate.toDate().year}"
                                : "-";

                            final time = scanDate != null
                                ? "${scanDate.toDate().hour}:${scanDate.toDate().minute.toString().padLeft(2, '0')}"
                                : "-";

                            StatusType statusType = StatusType.success;

                            final risk = (data["riskLevel"] ?? "")
                                .toString()
                                .toLowerCase();

                            if (risk.contains("tinggi") ||
                                risk.contains("high")) {
                              statusType = StatusType.danger;
                            } else if (risk.contains("sedang") ||
                                risk.contains("medium")) {
                              statusType = StatusType.warning;
                            } else {
                              statusType = StatusType.success;
                            }

                            return GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) =>
                                        ScanHistoryDetailPage(data: data),
                                  ),
                                );
                              },
                              child: Padding(
                                padding: const EdgeInsets.only(bottom: 16),
                                child: HistoryCard(
                                  productName: data["productName"] ?? "Produk",
                                  date: date,
                                  time: time,
                                  calories: "${data["calories"] ?? 0} kkal",
                                  sugar: "${data["sugar"] ?? 0} g",
                                  sodium: "${data["sodium"] ?? 0} mg",
                                  statusTitle: data["recommendation"] ?? "",
                                  statusDesc: data["analysisReason"] ?? "",
                                  statusType: statusType,
                                  placeholderColor: Colors.green.shade100,
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
            ),
          ],
        ),
      ),

      // BOTTOM NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 2, // Mengaktifkan menu 'Riwayat'
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF0F8A4B),
        unselectedItemColor: Colors.grey,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(fontSize: 12),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Beranda',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.qr_code_scanner),
            label: 'Scan',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.access_time_filled),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

enum StatusType { danger, warning, success }

class HistoryCard extends StatelessWidget {
  final String productName;
  final String date;
  final String time;
  final String calories;
  final String sugar;
  final String sodium;
  final String statusTitle;
  final String statusDesc;
  final StatusType statusType;
  final Color placeholderColor;

  const HistoryCard({
    super.key,
    required this.productName,
    required this.date,
    required this.time,
    required this.calories,
    required this.sugar,
    required this.sodium,
    required this.statusTitle,
    required this.statusDesc,
    required this.statusType,
    required this.placeholderColor,
  });

  @override
  Widget build(BuildContext context) {
    Color statusBgColor;
    Color statusTextColor;
    IconData statusIcon;

    switch (statusType) {
      case StatusType.danger:
        statusBgColor = const Color(0xFFFFEBEE);
        statusTextColor = const Color(0xFFC62828);
        statusIcon = Icons.warning_rounded;
        break;
      case StatusType.warning:
        statusBgColor = const Color(0xFFFFF8E1);
        statusTextColor = const Color(0xFFF57F17);
        statusIcon = Icons.warning_rounded;
        break;
      case StatusType.success:
        statusBgColor = const Color(0xFFE8F5E9);
        statusTextColor = const Color(0xFF2E7D32);
        statusIcon = Icons.check_circle_rounded;
        break;
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(14.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Gambar Produk
                Container(
                  width: 50,
                  height: 75,
                  decoration: BoxDecoration(
                    color: placeholderColor,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(Icons.fastfood, color: Colors.white38),
                ),
                const SizedBox(width: 14),

                // Detail Informasi Produk
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            productName,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                          const Icon(
                            Icons.more_vert,
                            color: Colors.black54,
                            size: 20,
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      // Tanggal & Waktu
                      Text(
                        "$date  •  $time",
                        style: TextStyle(
                          fontSize: 11,
                          color: Colors.grey.shade500,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Baris Informasi Nutrisi (Kalori, Gula, Natrium)
                      Row(
                        children: [
                          _buildNutrientInfo(
                            "Kalori",
                            calories,
                            Colors.black87,
                          ),
                          const SizedBox(width: 8),
                          _buildNutrientInfo(
                            "Gula",
                            sugar,
                            statusType == StatusType.danger
                                ? const Color(0xFFC62828)
                                : (statusType == StatusType.warning
                                      ? const Color(0xFFF57F17)
                                      : const Color(0xFF2E7D32)),
                          ),
                          const SizedBox(width: 8),
                          _buildNutrientInfo("Natrium", sodium, Colors.black87),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Bagian Banner Rekomendasi/Status di bawah kartu
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: statusBgColor,
              borderRadius: const BorderRadius.only(
                bottomLeft: Radius.circular(16),
                bottomRight: Radius.circular(16),
              ),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(statusIcon, color: statusTextColor, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        statusTitle,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: statusTextColor,
                        ),
                      ),
                      if (statusDesc.isNotEmpty) ...[
                        const SizedBox(height: 2),
                        Text(
                          statusDesc,
                          style: TextStyle(
                            fontSize: 11,
                            color: statusTextColor.withOpacity(0.9),
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildNutrientInfo(String label, String value, Color valueColor) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 4),
        decoration: BoxDecoration(
          color: const Color(0xFFF5F7FA),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          children: [
            Text(
              label,
              style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: valueColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
