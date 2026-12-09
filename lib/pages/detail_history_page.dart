import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../nutrition_converter.dart';

class ScanHistoryDetailPage extends StatelessWidget {
  final Map<String, dynamic> data;

  const ScanHistoryDetailPage({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    final Timestamp? scanDate = data["scanDate"];

    final date = scanDate != null
        ? "${scanDate.toDate().day}/${scanDate.toDate().month}/${scanDate.toDate().year}"
        : "-";

    final time = scanDate != null
        ? "${scanDate.toDate().hour}:${scanDate.toDate().minute.toString().padLeft(2, '0')}"
        : "-";

    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFA),
      appBar: AppBar(
        title: const Text(
          "Detail Riwayat Scan",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF0F8A4B),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // CARD PRODUK
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    data["productName"] ?? "-",
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 6),

                  Text(
                    "$date • $time",
                    style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // RISK
            _card(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    "Status Risiko",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  _riskBadge(data["riskLevel"] ?? ""),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // NUTRISI
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Informasi Nutrisi",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),

                  _item("Serving Size", data["servingSize"] ?? "-"),
                  _item(
                    "Kalori",
                    NutritionConverter.calorieLevel(
                      (data["calories"] ?? 0).toDouble(),
                    ),
                  ),
                  _item(
                    "Lemak Total",
                    NutritionConverter.fatLabel((data["fat"] ?? 0).toDouble()),
                  ),
                  _item("Lemak Jenuh", "${data["saturatedFat"] ?? 0} g"),
                  _item("Protein", "${data["protein"] ?? 0} g"),
                  _item("Karbohidrat", "${data["carbohydrate"] ?? 0} g"),
                  _item(
                    "Gula",
                    NutritionConverter.sugarLabel(
                      (data["sugar"] ?? 0).toDouble(),
                    ),
                  ),

                  _item("Serat", "${data["fiber"] ?? 0} g"),
                  _item(
                    "Natrium",
                    NutritionConverter.sodiumLabel(
                      (data["sodium"] ?? 0).toDouble(),
                    ),
                  ),
                  _item("Kolesterol", "${data["cholesterol"] ?? 0} mg"),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // ANALISIS
            _card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Analisis & Rekomendasi",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),

                  Text(
                    data["recommendation"] ?? "-",
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    data["analysisReason"] ?? "-",
                    style: const TextStyle(fontSize: 15, height: 1.5),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // CARD STYLE (konsisten dengan app kamu)
  Widget _card({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: child,
    );
  }

  // ITEM LIST (lebih besar & jelas)
  Widget _item(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: const TextStyle(fontSize: 15, color: Colors.black87),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }

Widget _riskBadge(String risk) {
  final color = NutritionConverter.riskColor(risk);
  final text = NutritionConverter.riskLabel(risk);

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: color.withOpacity(0.15),
      borderRadius: BorderRadius.circular(10),
    ),
    child: Text(
      text,
      style: TextStyle(
        fontSize: 14,
        color: color,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
}
