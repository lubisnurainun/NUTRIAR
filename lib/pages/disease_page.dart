import 'package:flutter/material.dart';
import 'result_page.dart';

class DiseasePage extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final double weight;
  final double height;

  const DiseasePage({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
  });

  @override
  State<DiseasePage> createState() => _DiseasePageState();
}

class _DiseasePageState extends State<DiseasePage> {
  final List<String> diseases = [
    "Diabetes",
    "Hipertensi",
    "Kolesterol Tinggi",
    "Jantung",
    "Asam Urat",
    "Obesitas",
    "Tidak ada",
  ];

  List<String> selected = [];

  // 🔥 HANDLE SELECT
  void toggleSelection(String item) {
    setState(() {
      if (item == "Tidak ada") {
        selected = ["Tidak ada"];
      } else {
        selected.remove("Tidak ada");

        if (selected.contains(item)) {
          selected.remove(item);
        } else {
          selected.add(item);
        }
      }
    });
  }

  // 🔥 NEXT PAGE (FIX ERROR DI SINI)
  void _nextPage() {
    if (selected.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Pilih minimal satu opsi")),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ResultPage(
          name: widget.name,
          gender: widget.gender,
          age: widget.age,
          weight: widget.weight,   // double
          height: widget.height,   // double
          diseases: selected,      // LIST
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,

        // 🔥 FIX BACK BUTTON
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [

            // HEADER (LEBIH BAGUS)
            Column(
              children: [
                Text(
                  "Halo ${widget.name} 👋",
                  style: const TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                ),

                const SizedBox(height: 10),

                const Text(
                  "Apakah Anda memiliki Riwayat Penyakit?",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Data ini digunakan untuk personalisasi analisis gizi",
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // 🔥 LIST PILIHAN
            Expanded(
              child: ListView.builder(
                itemCount: diseases.length,
                itemBuilder: (context, index) {
                  final item = diseases[index];
                  final isSelected = selected.contains(item);

                  return GestureDetector(
                    onTap: () => toggleSelection(item),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 200),
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: isSelected
                            ? const Color(0xFFE8F5E9)
                            : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected
                              ? const Color(0xFF4CAF50)
                              : Colors.transparent,
                          width: 2,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(
                            isSelected
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: const Color(0xFF4CAF50),
                          ),
                          const SizedBox(width: 12),
                          Text(
                            item,
                            style: const TextStyle(fontSize: 16),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),

            // 🔘 BUTTON
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _nextPage,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF4CAF50),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text(
                  "Lanjutkan",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
