import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/auth_services.dart';
import 'register_page.dart';
import 'home_screen.dart';
import '../services/user_services.dart';



class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController =
      TextEditingController(); // Controller untuk mengambil input email

  final passwordController =
      TextEditingController(); // Controller untuk mengambil input password

  final formKey = GlobalKey<FormState>(); // Key untuk validasi form login

  bool obscurePassword = true; // Menentukan apakah password disembunyikan

  bool rememberMe = true; // Status checkbox ingat saya

  bool isLoading = false; // Status loading saat login

  

  @override
  void dispose() {
    emailController.dispose(); // Membersihkan controller email
    passwordController.dispose(); // Membersihkan controller password
    super.dispose();
  }

  // Future<void> login() async {
  //   if (!formKey.currentState!.validate()) return;

  //   setState(() {
  //     isLoading = true;
  //   });

  //   try {
  //     await AuthService.login(
  //       email: emailController.text.trim(),
  //       password: passwordController.text.trim(),
  //     );

  //     if (!mounted) return;

  //     Navigator.pushReplacementNamed(
  //       context,
  //       "/home",
  //     );
  //   }
  //   on FirebaseAuthException catch (e) {
  //     String message = "Login gagal";

  //     if (e.code == "user-not-found") {
  //       message = "Email belum terdaftar";
  //     }

  //     if (e.code == "wrong-password") {
  //       message = "Password salah";
  //     }

  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text(message),
  //       ),
  //     );
  //   }

  //   setState(() {
  //     isLoading = false;
  //   });
  // }

  Future<void> login() async {
    // Validasi form
    if (!formKey.currentState!.validate()) return;

    setState(() {
      isLoading = true;
    });

    // Login ke Firebase
    final result = await AuthService.login(
      email: emailController.text.trim(),
      password: passwordController.text.trim(),
    );

    setState(() {
      isLoading = false;
    });

    // Jika gagal login
    if (result != null) {
      showMessage(result);
      return;
    }

    if (!mounted) return;

    // // Login berhasil
    // Navigator.pushReplacementNamed(context, "/home");

  
// Mengambil ulang data user dari Firestore

await UserService.loadUserFromFirestore();
final name = await UserService.getName() ?? "";
final gender = await UserService.getGender() ?? "";
final age = await UserService.getAge() ?? 0;
final weight = await UserService.getWeight() ?? 0;
final height = await UserService.getHeight() ?? 0;
final disease = await UserService.getDisease() ?? "";

// Menghitung BMI

double bmi = 0;

if (height > 0) {
  bmi = weight / ((height / 100) * (height / 100));
}

//  kategori BMI
String bmiCategory = "";

if (bmi < 18.5) {
  bmiCategory = "Kurus";
} else if (bmi < 25) {
  bmiCategory = "Normal";
} else if (bmi < 30) {
  bmiCategory = "Gemuk";
} else {
  bmiCategory = "Obesitas";
}

// Menghitung kebutuhan kalori harian (BMR)
double dailyCalories = 0;

if (gender == "Laki-laki") {
  dailyCalories =
      (10 * weight) +
      (6.25 * height) -
      (5 * age) +
      5;
} else {
  dailyCalories =
      (10 * weight) +
      (6.25 * height) -
      (5 * age) -
      161;
}

// Pindah ke HomeScreen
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
      dailyCalories: dailyCalories,
      bmiCategory: bmiCategory,
      diseases: disease.isEmpty ? [] : disease.split(","),
    ),
  ),
);
  }

  void showMessage(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  InputDecoration inputDecoration({
    required String label,
    required IconData icon,
    Widget? suffixIcon,
  }) {
    return InputDecoration(
      labelText: label, // Label field
      prefixIcon: Icon(icon), // Icon field
      suffixIcon: suffixIcon, // Icon tambahan
      filled: true, // Mengaktifkan background
      fillColor: Colors.white, // Warna background field
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
        borderSide: BorderSide(color: Colors.grey.shade300),
      ),
      focusedBorder: const OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(18)),
        borderSide: BorderSide(color: Color(0xFF0F8A4B), width: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF9FBFA),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 20),

          child: Form(
            key: formKey, // Menghubungkan form dengan validator

            child: Column(
              children: [
                const SizedBox(height: 40),

                Container(
                  width: 100,
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Color(0xFF0F8A4B),
                    shape: BoxShape.circle,
                  ),

                  child: const Icon(
                    Icons.health_and_safety,
                    size: 50,
                    color: Colors.white,
                  ),
                ),

                const SizedBox(height: 20),

                const Text(
                  "NUTRIAR",
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF0F8A4B),
                  ),
                ),

                const SizedBox(height: 8),

                const Text(
                  "Masuk untuk melihat riwayat scan\nserta data kesehatan Anda",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black54,
                    height: 1.5,
                  ),
                ),

                const SizedBox(height: 35),

                // EMAIL
                TextFormField(
                  controller: emailController, // Controller email

                  keyboardType: TextInputType.emailAddress, // Keyboard email

                  style: const TextStyle(fontSize: 17),

                  decoration: inputDecoration(
                    label: "Email",
                    icon: Icons.email_outlined,
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Email tidak boleh kosong";
                    }

                    if (!value.contains("@")) {
                      return "Format email tidak valid";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 18),

                // PASSWORD
                TextFormField(
                  controller: passwordController, // Controller password

                  obscureText: obscurePassword, // Menyembunyikan password

                  style: const TextStyle(fontSize: 17),

                  decoration: inputDecoration(
                    label: "Password",
                    icon: Icons.lock_outline,

                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),

                      onPressed: () {
                        setState(() {
                          obscurePassword =
                              !obscurePassword; // Menampilkan password
                        });
                      },
                    ),
                  ),

                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "Password tidak boleh kosong";
                    }

                    if (value.length < 6) {
                      return "Minimal 6 karakter";
                    }

                    return null;
                  },
                ),

                const SizedBox(height: 10),

                Row(
                  children: [
                    Checkbox(
                      value: rememberMe,

                      activeColor: const Color(0xFF0F8A4B),

                      onChanged: (value) {
                        setState(() {
                          rememberMe = value!; // Mengubah status ingat saya
                        });
                      },
                    ),

                    const Text("Ingat Saya", style: TextStyle(fontSize: 15)),

                    const Spacer(),

                    // TextButton(
                    //   onPressed: () {
                    //     Navigator.push(
                    //       context,
                    //       MaterialPageRoute(
                    //         builder: (_) => const RegisterPage(),
                    //       ),
                    //     );
                    //   },

                    //   child: const Text(
                    //     "Lupa Password?",
                    //     style: TextStyle(
                    //       color: Color(0xFF0F8A4B),
                    //       fontWeight: FontWeight.bold,
                    //     ),
                    //   ),
                    // ),
                    TextButton(
                      onPressed: () async {
                        // Cek apakah email sudah diisi
                        if (emailController.text.trim().isEmpty) {
                          showMessage("Masukkan email terlebih dahulu.");
                          return;
                        }

                        // Mengirim email reset password
                        final result = await AuthService.resetPassword(
                          email: emailController.text.trim(),
                        );

                        // Jika berhasil
                        if (result == null) {
                          showMessage(
                            "Link reset password berhasil dikirim ke email Anda.",
                          );
                        } else {
                          // Jika gagal
                          showMessage(result);
                        }
                      },

                      child: const Text(
                        "Lupa Password?",
                        style: TextStyle(
                          color: Color(0xFF0F8A4B),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                // BUTTON LOGIN
                SizedBox(
                  width: double.infinity,
                  height: 58,

                  child: ElevatedButton(
                    onPressed: isLoading
                        ? null
                        : login, // Menjalankan fungsi login

                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF0F8A4B),

                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),

                    child: isLoading
                        ? const CircularProgressIndicator(color: Colors.white)
                        : const Text(
                            "MASUK",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                  ),
                ),

                const SizedBox(height: 24),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Belum memiliki akun?",
                      style: TextStyle(fontSize: 15),
                    ),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const RegisterPage(),
                          ),
                        );
                      },

                      child: const Text(
                        "Daftar",
                        style: TextStyle(
                          color: Color(0xFF0F8A4B),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Container(
                  padding: const EdgeInsets.all(16),

                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),

                    borderRadius: BorderRadius.circular(18),
                  ),

                  child: const Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline, color: Color(0xFF0F8A4B)),

                      SizedBox(width: 12),

                      Expanded(
                        child: Text(
                          "Aplikasi Nutriar membantu pengguna memahami kandungan nutrisi makanan melalui proses scan label nutrisi secara otomatis.",
                          style: TextStyle(fontSize: 14, height: 1.5),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
