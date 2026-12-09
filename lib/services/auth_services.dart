import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  // Instance Firebase Authentication
  static final FirebaseAuth _auth = FirebaseAuth.instance;
  // Mengambil data user yang sedang login
  static User? get currentUser => _auth.currentUser;
  // Mengecek apakah user sudah login
  static bool get isLoggedIn => _auth.currentUser != null;

  // REGISTER
  static Future<String?> register({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      return null; // Berhasil register
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "email-already-in-use":
          return "Email sudah digunakan.";

        case "invalid-email":
          return "Format email tidak valid.";

        case "weak-password":
          return "Password minimal 6 karakter.";

        default:
          return e.message ?? "Terjadi kesalahan.";
      }
    } catch (e) {
      return e.toString();
    }
  }

  // LOGIN
  static Future<String?> login({
    required String email,
    required String password,
  }) async {
    try {
      await _auth.signInWithEmailAndPassword(email: email, password: password);

      return null; // Login berhasil
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "user-not-found":
          return "Email belum terdaftar.";

        case "wrong-password":
          return "Password salah.";

        case "invalid-credential":
          return "Email atau password salah.";

        case "invalid-email":
          return "Format email tidak valid.";

        case "too-many-requests":
          return "Terlalu banyak percobaan login. Coba lagi nanti.";

        default:
          return e.message ?? "Login gagal.";
      }
    } catch (e) {
      return e.toString();
    }
  }

  // RESET PASSWORD
  static Future<String?> resetPassword({required String email}) async {
    try {
      await _auth.sendPasswordResetEmail(email: email);

      return null;
    } on FirebaseAuthException catch (e) {
      switch (e.code) {
        case "user-not-found":
          return "Email belum terdaftar.";

        case "invalid-email":
          return "Format email tidak valid.";

        default:
          return e.message ?? "Gagal mengirim email reset password.";
      }
    } catch (e) {
      return e.toString();
    }
  }

  // LOGOUT
  static Future<void> logout() async {
    await _auth.signOut(); // Keluar dari akun Firebase
  }
}
