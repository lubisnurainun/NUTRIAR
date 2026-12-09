import 'package:flutter/material.dart';
import 'disease_page.dart';

class HeightPage extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final double weight;

  const HeightPage({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.weight,
  });

  @override
  State<HeightPage> createState() => _HeightPageState();
}

class _HeightPageState extends State<HeightPage> {
  int selectedHeight = 160;
  String unit = "cm";

  // scroll langsung ke default 160
  // index 0 = 100cm, jadi 160cm = index 60
  final FixedExtentScrollController _scrollController =
      FixedExtentScrollController(initialItem: 60);

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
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
            "Tinggi Badan Anda",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          const Text(
            "Pilih tinggi badan Anda",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),

          const SizedBox(height: 20),

          // UNIT BUTTON
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [_unitButton("cm")],
          ),

          const SizedBox(height: 20),

          // PICKER — 100cm sampai 250cm
          Expanded(
            child: ListWheelScrollView.useDelegate(
              controller: _scrollController, // pakai controller
              itemExtent: 60,
              perspective: 0.003,
              diameterRatio: 1.5,
              physics: const FixedExtentScrollPhysics(),

              onSelectedItemChanged: (index) {
                setState(() {
                  selectedHeight = index + 100; // index 0 = 100cm
                });
              },

              childDelegate: ListWheelChildBuilderDelegate(
                childCount: 151, // FIX: tepat 151 item (100–250 cm)
                builder: (context, index) {
                  final height = index + 100; // mulai dari 100
                  final isSelected = selectedHeight == height;

                  return Center(
                    child: Text(
                      "$height cm", // tampilkan satuan
                      style: TextStyle(
                        fontSize: isSelected ? 28 : 20,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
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
                      builder: (context) => DiseasePage(
                        name: widget.name,
                        gender: widget.gender,
                        age: widget.age,
                        weight: widget.weight,

                        // kirim dalam CM
                        height: selectedHeight.toDouble(),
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

  // BUTTON UNIT
  Widget _unitButton(String value) {
    final isSelected = unit == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          unit = value;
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
