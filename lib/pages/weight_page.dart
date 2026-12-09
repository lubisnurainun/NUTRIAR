import 'package:flutter/material.dart';
import 'height_page.dart';

class WeightPage extends StatefulWidget {
  final String name;
  final String gender;
  final int age;

  const WeightPage({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
  });

  @override
  State<WeightPage> createState() => _WeightPageState();
}

class _WeightPageState extends State<WeightPage> {
  int selectedWeight = 60;
  String unit = "kg";

  //scroll langsung ke default 60
  final FixedExtentScrollController _scrollController =
      FixedExtentScrollController(initialItem: 59); // index 59 = 60 kg

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  // convert ke kg kalau user pilih lb
  double get weightInKg {
    if (unit == "kg") return selectedWeight.toDouble();
    return selectedWeight * 0.453592;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),

      body: Column(
        children: [

          const SizedBox(height: 20),

          Text(
            "Halo ${widget.name} ",
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 10),

          const Text(
            "Berat Badan Anda",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 10),

          const Text(
            "Pilih berat badan Anda",
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey,
            ),
          ),

          const SizedBox(height: 20),

          // TOGGLE KG / LB
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _unitButton("kg"),
              const SizedBox(width: 10),
            ],
          ),

          const SizedBox(height: 20),

          // PICKER — mulai dari 1, tidak ada angka negatif
          Expanded(
            child: ListWheelScrollView.useDelegate(
              controller: _scrollController, // pakai controller
              itemExtent: 60,
              perspective: 0.003,
              diameterRatio: 1.5,
              physics: const FixedExtentScrollPhysics(),

              onSelectedItemChanged: (index) {
                setState(() {
                  selectedWeight = index + 1; // index 0 = 1 kg/lb
                });
              },

              childDelegate: ListWheelChildBuilderDelegate(
                childCount: 200, // FIX: batasi tepat 200 item (1-200)
                builder: (context, index) {
                  final weight = index + 1; // mulai dari 1
                  final isSelected = selectedWeight == weight;

                  return Center(
                    child: Text(
                      "$weight ${unit}", // tampilkan satuan
                      style: TextStyle(
                        fontSize: isSelected ? 28 : 20,
                        fontWeight:
                            isSelected ? FontWeight.bold : FontWeight.normal,
                        color: isSelected
                            ? const Color(0xFF4CAF50)
                            : Colors.grey,
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // 🔘 BUTTON
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HeightPage(
                        name: widget.name,
                        gender: widget.gender,
                        age: widget.age,
                        weight: weightInKg, // selalu kirim dalam kg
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
                  "Lanjut",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }

  // BUTTON KG/LB
  Widget _unitButton(String value) {
    final isSelected = unit == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          unit = value;
          // reset picker ke posisi 60 saat ganti unit
          _scrollController.jumpToItem(59);
          selectedWeight = 60;
        });
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFF4CAF50) : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          value.toUpperCase(),
          style: TextStyle(
            color: isSelected ? Colors.white : Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}
