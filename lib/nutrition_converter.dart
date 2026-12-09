import 'package:flutter/material.dart';

class NutritionConverter {
  //  GULA (1 sdt = 4 gram)
  static double sugarToTeaspoon(double gram) {
    return gram / 4;
  }

  static String sugarLabel(double gram) {
    final tsp = sugarToTeaspoon(gram);
    return "${tsp.toStringAsFixed(1)} sdt gula";
  }

  //  LEMAK (1 sdt = 5 gram)
  static double fatToTeaspoon(double gram) {
    return gram / 5;
  }

  static String fatLabel(double gram) {
    final tsp = fatToTeaspoon(gram);
    return "${tsp.toStringAsFixed(1)} sdt ";
  }

  //  NATRIUM (1 sdt garam = 2300 mg)
  static double sodiumToTeaspoon(double mg) {
    return mg / 2300;
  }

  static String sodiumLabel(double mg) {
    final tsp = sodiumToTeaspoon(mg);
    return "${tsp.toStringAsFixed(2)} sdt garam";
  }

  //  KALORI (LEVEL ENERGI)
  static String calorieLevel(double cal) {
    if (cal < 100) return "Rendah energi";
    if (cal < 300) return "Sedang energi";
    return "Tinggi energi";
  }

  static String caloriePercent(double cal) {
    final percent = (cal / 2000) * 100;
    return "${percent.toStringAsFixed(0)}% kebutuhan harian";
  }

  //  RISK LABEL (TEKS)
  static String riskLabel(String risk) {
    final r = risk.toLowerCase();

    if (r.contains("tinggi")) return "Tidak Disarankan";
    if (r.contains("sedang")) return "Perlu Dibatasi";
    return "Aman Dikonsumsi";
  }

  //  RISK COLOR (HEX MANUAL)
  static Color riskColor(String risk) {
    final r = risk.toLowerCase();

    if (r.contains("tinggi")) {
      return const Color(0xFFE53935); // merah
    }

    if (r.contains("sedang")) {
      return const Color(0xFFF9A825); // kuning
    }

    return const Color(0xFF2E7D32); // hijau
  }
}