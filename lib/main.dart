import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:absensi/presentation/login_page.dart';
import 'package:google_fonts/google_fonts.dart';
import 'firebase_options.dart'; // Impor konfigurasi Firebase yang dihasilkan

void main() async {
  WidgetsFlutterBinding
      .ensureInitialized(); // Pastikan Flutter binding telah diinisialisasi
  try {
    await Firebase.initializeApp(
      options: DefaultFirebaseOptions
          .currentPlatform, // Gunakan konfigurasi untuk platform yang sesuai
    );
    print("✅ Firebase berhasil terhubung!"); // Debugging: Log jika sukses
  } catch (e) {
    print("❌ Firebase gagal terhubung: $e"); // Debugging: Log jika gagal
  }
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
      ),
      home: const FirebaseCheckPage(),
    );
  }
}

class FirebaseCheckPage extends StatelessWidget {
  const FirebaseCheckPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cek Firebase")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              "Cek Terminal untuk Log Firebase",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const LoginPage()),
                );
              },
              child: const Text("Ke Halaman Login"),
            ),
          ],
        ),
      ),
    );
  }
}