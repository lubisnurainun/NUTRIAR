import 'package:flutter/material.dart';
import '../controllers/user_controllers.dart';

class EditProfilePage extends StatefulWidget {
  final String name;
  final String gender;
  final int age;
  final double weight;
  final double height;
  final List<String> diseases;

  const EditProfilePage({
    super.key,
    required this.name,
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
    required this.diseases,
  });

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  // CONTROLLER MVC
  final UserController controller = UserController();

  // INPUT CONTROLLER
  late TextEditingController nameController;
  late String selectedGender;
  late TextEditingController ageController;
  late TextEditingController weightController;
  late TextEditingController heightController;

  late List<String> selectedDiseases;

  // final List<String> genderOptions = ["Perempuan", "Laki-Laki"];
  final List<String> diseaseOptions = [
    "Diabetes",
    "Kolesterol Tinggi",
    "Asam Urat",
    "Obesitas",
    "Hipertensi",
    "Hipotensi",
    "Penyakit Jantung",
    "Stroke",
    "Maag",
    "GERD",
    "Sembelit",
    "Penyakit Ginjal",
    "Hepatitis",
    "Osteoporosis",
    "Radang Sendi",
    "Rematik",
    "Asma",
    "Anemia",
    "Demensia",
    "Alzheimer",
    "Alergi Makanan",
    "Intoleransi Laktosa",
    "Gangguan Tidur",
    "Vertigo",
    "Tidak Ada Riwayat Penyakit",
  ];

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: widget.name);
    ageController = TextEditingController(text: widget.age.toString());
    weightController = TextEditingController(text: widget.weight.toString());
    heightController = TextEditingController(text: widget.height.toString());

    selectedDiseases = List.from(widget.diseases);

    selectedGender =
        (widget.gender == "Laki-laki" || widget.gender == "Perempuan")
        ? widget.gender
        : "Laki-laki";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7F5),

      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7F5),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          "Edit Profil",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1B5E20),
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Informasi Dasar",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),

              const SizedBox(height: 18),

              _field("Nama Lengkap", nameController, Icons.person_outline),

              const SizedBox(height: 18),

              DropdownButtonFormField<String>(
                value: selectedGender,

                decoration: const InputDecoration(
                  labelText: "Jenis Kelamin",
                  prefixIcon: Icon(Icons.person_outline),
                ),

                items: const [
                  DropdownMenuItem(
                    value: "Laki-laki",
                    child: Text("Laki-laki"),
                  ),
                  DropdownMenuItem(
                    value: "Perempuan",
                    child: Text("Perempuan"),
                  ),
                ],

                onChanged: (value) {
                  setState(() {
                    selectedGender = value!;
                  });
                },
              ),

              const SizedBox(height: 18),

              _field(
                "Usia",
                ageController,
                Icons.calendar_today_outlined,
                type: TextInputType.number,
              ),

              _field(
                "Berat Badan (kg)",
                weightController,
                Icons.monitor_weight_outlined,
                type: TextInputType.number,
              ),

              _field(
                "Tinggi Badan (cm)",
                heightController,
                Icons.height,
                type: TextInputType.number,
              ),

              const SizedBox(height: 28),

              const Text(
                "Riwayat Penyakit",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1B5E20),
                ),
              ),

              const SizedBox(height: 18),

              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                ),

                child: ExpansionTile(
                  title: const Text("Pilih Riwayat Penyakit"),

                  subtitle: Text(
                    selectedDiseases.isEmpty
                        ? "Belum dipilih"
                        : selectedDiseases.join(", "),
                  ),

                  children: diseaseOptions.map((disease) {
                    final isSelected = selectedDiseases.contains(disease);

                    return CheckboxListTile(
                      value: isSelected,
                      title: Text(disease),

                      onChanged: (value) {
                        setState(() {
                          if (isSelected) {
                            selectedDiseases.remove(disease);
                            return;
                          }

                          if (disease == "Tidak Ada Riwayat Penyakit") {
                            selectedDiseases = ["Tidak Ada Riwayat Penyakit"];
                            return;
                          }

                          selectedDiseases.remove("Tidak Ada Riwayat Penyakit");

                          if (!selectedDiseases.contains(disease)) {
                            selectedDiseases.add(disease);
                          }
                        });
                      },
                    );
                  }).toList(),
                ),
              ),

              const SizedBox(height: 36),

              // BUTTON SIMPAN
              SizedBox(
                width: double.infinity,
                height: 60,

                child: ElevatedButton(
                  onPressed: () async {
                    await controller.saveOrUpdateUser(
                      name: nameController.text,
                      gender: selectedGender,
                      age: int.tryParse(ageController.text) ?? 0,
                      height: double.tryParse(heightController.text) ?? 0,
                      weight: double.tryParse(weightController.text) ?? 0,
                      disease: selectedDiseases,
                    );

                    if (mounted) {
                      Navigator.of(context).maybePop({
                        "name": nameController.text,
                        "gender": selectedGender,
                        "age": int.tryParse(ageController.text) ?? 0,
                        "weight": double.tryParse(weightController.text) ?? 0,
                        "height": double.tryParse(heightController.text) ?? 0,
                        "diseases": selectedDiseases,
                      });
                     
                    }
                  },

                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF43A047),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),

                  child: const Text(
                    "Simpan Perubahan",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // WIDGET INPUT

  Widget _field(
    String label,
    TextEditingController controller,
    IconData icon, {
    TextInputType type = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18),
      child: TextField(
        controller: controller,
        keyboardType: type,
        decoration: InputDecoration(labelText: label, prefixIcon: Icon(icon)),
      ),
    );
  }
}
