// Semua data user dari awal sampai akhir flow disimpan di sini
class UserData {
  // DATA DASAR USER
  

  final String name;        // Nama user (input dari NamePage)
  final String gender;      // Jenis kelamin (GenderPage)
  final int age;            // Usia (AgePage)
  final double weight;      // Berat badan dalam kg
  final double height;      // Tinggi badan dalam cm
  //  DATA KESEHATAN
  final List<String> diseases; // List riwayat penyakit yang dipilih user

  //  HASIL PERHITUNGAN
  final double bmi;             // Nilai BMI (hasil perhitungan)
  final String bmiCategory;     // Kategori BMI (Normal, Kurus, dll)
  final double dailyCalories;   // Kebutuhan kalori harian

  //  CONSTRUCTOR
  const UserData({
    required this.name,
    required this.gender,
    required this.age,
    required this.weight,
    required this.height,
    required this.diseases,
    required this.bmi,
    required this.bmiCategory,
    required this.dailyCalories,
  });

  //  LOGIC: HITUNG BMI 

  //  Fungsi static = bisa dipakai tanpa buat object dulu
  static double calculateBMI(double weight, double height) {
    // tinggi diubah dari cm ke meter dulu
    final heightInMeter = height / 100;

    // rumus BMI
    return weight / (heightInMeter * heightInMeter);
  }

  //  LOGIC: KATEGORI BMI

  static String getBMICategory(double bmi) {
    // Standar WHO sederhana
    if (bmi < 18.5) return "Kurus";
    if (bmi < 25) return "Normal";
    if (bmi < 30) return "Gemuk";
    return "Obesitas";
  }

  // 
  // HITUNG KALORI HARIAN
  // 

  static double calculateCalories({
    required String gender,
    required double weight,
    required double height,
    required int age,
  }) {
    // Rumus Mifflin-St Jeor (dipakai aplikasi kesehatan modern)

    if (gender == "Laki-laki") {
      return (10 * weight) + (6.25 * height) - (5 * age) + 5;
    } else {
      return (10 * weight) + (6.25 * height) - (5 * age) - 161;
    }
  }

  // 
  // FACTORY BUILDER
  // 

  // Ini bagian paling penting:
  // bikin UserData SEKALIGUS hitung semua otomatis
  factory UserData.create({
    required String name,
    required String gender,
    required int age,
    required double weight,
    required double height,
    required List<String> diseases,
  }) {
    // hitung BMI
    final bmi = calculateBMI(weight, height);

    // tentukan kategori BMI
    final category = getBMICategory(bmi);

    // hitung kebutuhan kalori
    final calories = calculateCalories(
      gender: gender,
      weight: weight,
      height: height,
      age: age,
    );

    // return object lengkap
    return UserData(
      name: name,
      gender: gender,
      age: age,
      weight: weight,
      height: height,
      diseases: diseases,
      bmi: bmi,
      bmiCategory: category,
      dailyCalories: calories,
    );
  }

  // 
  //  COPY WITH (ADVANCED)
  // 

  // dipakai kalau nanti mau update sebagian data tanpa bikin ulang semua
  UserData copyWith({
    String? name,
    String? gender,
    int? age,
    double? weight,
    double? height,
    List<String>? diseases,
  }) {
    return UserData.create(
      name: name ?? this.name,
      gender: gender ?? this.gender,
      age: age ?? this.age,
      weight: weight ?? this.weight,
      height: height ?? this.height,
      diseases: diseases ?? this.diseases,
    );
  }
}