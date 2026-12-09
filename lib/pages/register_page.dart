import 'package:flutter/material.dart';
import 'name_page.dart';
import '../services/auth_services.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final emailController =
      TextEditingController(); // Controller untuk mengambil input email

  final passwordController =
      TextEditingController(); // Controller untuk mengambil input password

  final confirmPasswordController =
      TextEditingController(); // Controller untuk mengambil input konfirmasi password

  bool isLoading = false; // Status loading saat proses register

  Future<void> register() async {
    final email = emailController.text.trim(); // Ambil email

    final password = passwordController.text.trim(); // Ambil password

    final confirmPassword =
        confirmPasswordController.text.trim(); // Ambil konfirmasi password

    // Validasi email kosong
    if (email.isEmpty) {
      showMessage("Email tidak boleh kosong");
      return;
    }

    // Validasi password kosong
    if (password.isEmpty) {
      showMessage("Password tidak boleh kosong");
      return;
    }

    // Validasi minimal 6 karakter
    if (password.length < 6) {
      showMessage("Password minimal 6 karakter");
      return;
    }

    // Validasi password dan konfirmasi password harus sama
    if (password != confirmPassword) {
      showMessage("Konfirmasi password tidak sesuai");
      return;
    }

    setState(() {
      isLoading = true; // Menampilkan loading
    });

    // Register ke Firebase Authentication
    final result = await AuthService.register(
      email: email,
      password: password,
    );

    setState(() {
      isLoading = false; // Menyembunyikan loading
    });

    // Jika gagal register
    if (result != null) {
      showMessage(result);
      return;
    }

    // Jika berhasil register
    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => const NamePage(), // Masuk ke pengisian data diri
      ),
    );
  }

  // Menampilkan snackbar pesan
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose(); // Hapus controller email

    passwordController.dispose(); // Hapus controller password

    confirmPasswordController.dispose(); // Hapus controller konfirmasi password

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7FBF8),

      appBar: AppBar(
        title: const Text("Daftar Akun"),
        centerTitle: true,
        backgroundColor: const Color(0xFF0F8A4B),
        foregroundColor: Colors.white,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),

        child: Column(
          children: [
            const SizedBox(height: 40),

            const Icon(
              Icons.person_add_alt_1,
              size: 90,
              color: Color(0xFF0F8A4B),
            ),

            const SizedBox(height: 20),

            const Text(
              "Buat Akun NutriAR",
              style: TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            const Text(
              "Daftar terlebih dahulu untuk menggunakan aplikasi",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                color: Colors.grey,
              ),
            ),

            const SizedBox(height: 35),

            TextField(
              controller: emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: InputDecoration(
                labelText: "Email",
                prefixIcon: const Icon(Icons.email_outlined),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Password",
                prefixIcon: const Icon(Icons.lock_outline),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: "Konfirmasi Password",
                prefixIcon: const Icon(Icons.lock_reset),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),

            const SizedBox(height: 28),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: isLoading ? null : register,

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF0F8A4B),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),

                child: isLoading
                    ? const CircularProgressIndicator(
                        color: Colors.white,
                      )
                    : const Text(
                        "Daftar",
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
              ),
            ),

            const SizedBox(height: 20),

            TextButton(
              onPressed: () {
                Navigator.pop(context); // Kembali ke halaman login
              },
              child: const Text(
                "Sudah punya akun? Login",
                style: TextStyle(
                  fontSize: 15,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}