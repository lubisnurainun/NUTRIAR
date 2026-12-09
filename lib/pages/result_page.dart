import 'package:flutter/material.dart';
import 'home_screen.dart';
import '../services/user_services.dart';
//import '../services/firestore_services.dart';

class ResultPage extends StatelessWidget {
  final String name;
  final String gender;
  final int age;
  final double weight;
  final double height; // cm
  final List<String> diseases;

  const ResultPage({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
    required this.diseases,
  });

  // BMI
  // height dari input = CM
  // jadi harus dibagi 100 dulu
  double get bmi {
    double heightInMeter = height / 100;
    return weight / (heightInMeter * heightInMeter);
  }
  // double get bmi => weight / (height * height);
  // double get bmi => weight / ((height / 100) * (height / 100));

  // BMR / KALORI HARIAN
  double get bmr {
    if (gender == "Laki-laki") {
      return (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      return (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }
  }

  // BMI CATEGORY
  String get bmiCategory {
    if (bmi < 18.5) {
      return "Berat Badan Kurang";
    } else if (bmi < 25) {
      return "Normal";
    } else if (bmi < 30) {
      return "Berat Badan Berlebih";
    } else {
      return "Obesitas";
    }
  }

  //  BMI COLOR
  Color get bmiColor {
    if (bmi < 18.5) {
      return Colors.orange;
    } else if (bmi < 25) {
      return Colors.green;
    } else if (bmi < 30) {
      return Colors.amber;
    } else {
      return Colors.red;
    }
  }

  // INSIGHT
  String get insight {
    if (bmi < 18.5) {
      return "Berat badan Anda berada di bawah normal";
    } else if (bmi < 25) {
      return "Berat badan Anda ideal 👍";
    } else if (bmi < 30) {
      return "Mulai waspada terhadap kenaikan berat badan";
    } else {
      return "Risiko kesehatan meningkat ⚠️";
    }
  }

  // REKOMENDASI
  List<String> get recommendations {
    List<String> result = [];

    // berdasarkan BMI
    if (bmi < 18.5) {
      result.add("Perbanyak makanan tinggi protein dan kalori");
      result.add("Konsumsi susu, telur, dan daging tanpa lemak");
    } else if (bmi < 25) {
      result.add("Pertahankan pola makan seimbang");
      result.add("Tetap aktif berolahraga secara rutin");
    } else {
      result.add("Kurangi makanan tinggi gula dan lemak");
      result.add("Perbanyak sayur dan aktivitas fisik");
    }

    // berdasarkan penyakit
    if (diseases.contains("Diabetes")) {
      result.add("Batasi minuman manis dan gula tambahan");
    }

    if (diseases.contains("Hipertensi")) {
      result.add("Kurangi makanan tinggi garam dan natrium");
    }

    if (diseases.contains("Kolesterol Tinggi")) {
      result.add("Hindari gorengan dan lemak jenuh");
    }

    if (diseases.contains("Asam Urat")) {
      result.add("Batasi makanan tinggi purin");
    }

    if (diseases.contains("Jantung")) {
      result.add("Pilih makanan rendah lemak dan rendah garam");
    }

    if (diseases.contains("Obesitas")) {
      result.add("Atur porsi makan dan kurangi fast food");
    }

    if (diseases.contains("Tidak ada")) {
      result.add("Pertahankan gaya hidup sehat ");
    }

    return result;
  }

  // BMI BAR
  Widget bmiBar() {
    return Column(
      children: [
        Row(
          children: [
            _segment(Colors.orange, "Berat Badan Kurang"),
            _segment(Colors.green, "Normal"),
            _segment(Colors.amber, "Berat Badan Berlebih"),
            _segment(Colors.red, "Obesitas"),
          ],
        ),

        const SizedBox(height: 8),

        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text("<18.5", style: TextStyle(color: Colors.white, fontSize: 10)),
            Text("18.5", style: TextStyle(color: Colors.white, fontSize: 10)),
            Text("25", style: TextStyle(color: Colors.white, fontSize: 10)),
            Text("30+", style: TextStyle(color: Colors.white, fontSize: 10)),
          ],
        ),
      ],
    );
  }

  Widget _segment(Color color, String label) {
    final bool isActive = bmiCategory == label;

    return Expanded(
      child: Container(
        height: isActive ? 16 : 10,
        margin: const EdgeInsets.symmetric(horizontal: 2),

        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(5),

          border: isActive ? Border.all(color: Colors.white, width: 2) : null,
        ),
      ),
    );
  }

  // UI
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,

      appBar: AppBar(
        backgroundColor: const Color(0xFF4CAF50),

        title: const Text(
          "Hasil Analisis",
          style: TextStyle(color: Colors.white),
        ),

        iconTheme: const IconThemeData(color: Colors.white),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
        
            //  USER CARD
        
            _card(
              Row(
                children: [
                  const CircleAvatar(
                    radius: 28,
                    backgroundColor: Color(0xFF4CAF50),

                    child: Icon(Icons.person, color: Colors.white, size: 28),
                  ),

                  const SizedBox(width: 14),

                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      Text(
                        "$age tahun • $gender",
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

        
            //  BMI CARD
        
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),

              decoration: BoxDecoration(
                color: const Color(0xFF4CAF50),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [
                  const Text(
                    "IMT (BMI) Anda",
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),

                  const SizedBox(height: 10),

                  // BMI VALUE
                  Text(
                    bmi.toStringAsFixed(1),

                    style: const TextStyle(
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  // BMI BADGE
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 5,
                    ),

                    decoration: BoxDecoration(
                      color: bmiColor,
                      borderRadius: BorderRadius.circular(20),
                    ),

                    child: Text(
                      bmiCategory,

                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  bmiBar(),
                ],
              ),
            ),

            const SizedBox(height: 16),

        
            // INSIGHT
        
            _card(
              Row(
                children: [
                  const Icon(Icons.info_outline, color: Color(0xFF4CAF50)),

                  const SizedBox(width: 10),

                  Expanded(child: Text(insight)),
                ],
              ),
            ),

            const SizedBox(height: 16),

        
            // KALORI
        
            _card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Kebutuhan Kalori Harian",

                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "${bmr.toStringAsFixed(0)} kkal/hari",

                    style: const TextStyle(
                      fontSize: 28,
                      color: Color(0xFF4CAF50),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

        
            // RIWAYAT PENYAKIT
        
            _card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Riwayat Penyakit",

                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),

                  const SizedBox(height: 10),

                  Wrap(
                    spacing: 8,
                    runSpacing: 8,

                    children: diseases.map((e) {
                      return Chip(
                        label: Text(e),

                        backgroundColor: const Color(0xFFE8F5E9),

                        labelStyle: const TextStyle(color: Color(0xFF2E7D32)),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

        
            // REKOMENDASI
        
            _card(
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Rekomendasi Gizi",

                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                  ),

                  const SizedBox(height: 12),

                  ...recommendations.map((e) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),

                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(
                            Icons.check_circle,
                            color: Color(0xFF4CAF50),
                            size: 18,
                          ),

                          const SizedBox(width: 8),

                          Expanded(child: Text(e)),
                        ],
                      ),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 24),

        
            // BUTTON
        
            SizedBox(
              child: ElevatedButton(
                onPressed: () async {
                  await UserService.saveUser(
                    name: name,
                    gender: gender,
                    age: age,
                    height: height,
                    weight: weight,
                    disease: diseases.join(", "),
                  );


                  final testName = await UserService.getName();
                  print("DATA TERSIMPAN = $testName");

                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => HomeScreen(
                        name: name,
                        gender: gender,
                        age: age,
                        weight: weight,
                        height: height,
                        bmi: bmi,
                        dailyCalories: bmr,
                        bmiCategory: bmiCategory,
                        diseases: diseases,
                      ),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                child: const Text(
                  "Mulai Scan",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  //  CARD REUSABLE
  Widget _card(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),

      child: child,
    );
  }
}
