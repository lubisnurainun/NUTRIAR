import 'package:flutter/material.dart';
import 'weight_page.dart';

class AgePage extends StatefulWidget {
  final String name;
  final String gender;

  const AgePage({super.key, required this.name, required this.gender});

  @override
  State<AgePage> createState() => _AgePageState();
}

class _AgePageState extends State<AgePage> {
  int selectedAge = 25;

  // default umur ke 25
  final FixedExtentScrollController _scrollController =
      FixedExtentScrollController(initialItem: 24); // index 24 = usia 25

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
            "Halo ${widget.name} 👋",
            style: const TextStyle(color: Colors.grey),
          ),

          const SizedBox(height: 10),

          const Text(
            "Berapa usia Anda?",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          const Text(
            "Pilih usia Anda untuk melanjutkan",
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),

          const SizedBox(height: 40),

        //picker age
          Expanded(
            child: ListWheelScrollView.useDelegate(
              controller: _scrollController, // 🔥 pakai controller
              itemExtent: 60,
              perspective: 0.003,
              diameterRatio: 1.5,
              physics: const FixedExtentScrollPhysics(),

              onSelectedItemChanged: (index) {
                setState(() {
                  selectedAge = index + 1; // index 0 = usia 1
                });
              },

              childDelegate: ListWheelChildBuilderDelegate(
                childCount: 100, // batasi tepat 100 item (1-100)
                builder: (context, index) {
                  final age = index + 1; // mulai dari 1
                  final isSelected = selectedAge == age;

                  return Center(
                    child: Text(
                      "$age tahun",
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
                      builder: (context) => WeightPage(
                        name: widget.name,
                        gender: widget.gender,
                        age: selectedAge,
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
}
