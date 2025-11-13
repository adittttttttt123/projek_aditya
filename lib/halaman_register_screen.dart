import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'halaman_profil_screen.dart';

class HalamanRegisterScreen extends StatefulWidget {
  const HalamanRegisterScreen({super.key});

  @override
  State<HalamanRegisterScreen> createState() => _HalamanRegisterScreenState();
}

class _HalamanRegisterScreenState extends State<HalamanRegisterScreen> {
  final namaC = TextEditingController();
  final emailC = TextEditingController();
  final passC = TextEditingController();

  String? namaError;
  String? emailError;
  String? passError;

  void validateAndRegister() {
    setState(() {
      namaError = namaC.text.isEmpty ? "Nama wajib diisi" : null;
      emailError = emailC.text.isEmpty ? "Email wajib diisi" : null;
      passError = passC.text.isEmpty ? "Password wajib diisi" : null;
    });

    if (namaError == null && emailError == null && passError == null) {

      Get.to(() => const HalamanProfilScreen());

      Get.snackbar(
        "Berhasil",
        "Pendaftaran berhasil!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade200,
        colorText: Colors.black,
        duration: const Duration(seconds: 2),
      );
    } else {
      Get.snackbar(
        "Error",
        "Semua field wajib diisi!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red.shade200,
        colorText: Colors.black,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Center(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundImage: NetworkImage(
                    "https://upload.wikimedia.org/wikipedia/id/1/10/Universitas_Duta_Bangsa_logo.jpeg",
                  ),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: namaC,
                  decoration: InputDecoration(
                    labelText: "Nama Lengkap",
                    border: const OutlineInputBorder(),
                    errorText: namaError,
                  ),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: emailC,
                  decoration: InputDecoration(
                    labelText: "Email",
                    border: const OutlineInputBorder(),
                    errorText: emailError,
                  ),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: passC,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: const OutlineInputBorder(),
                    errorText: passError,
                  ),
                  obscureText: true,
                ),
                const SizedBox(height: 20),

                ElevatedButton(
                  onPressed: validateAndRegister,
                  child: const Text("Register"),
                ),
                const SizedBox(height: 10),

                GestureDetector(
                  onTap: () => Get.back(),
                  child: const Text(
                    "Sudah punya akun? Login",
                    style: TextStyle(
                      decoration: TextDecoration.underline,
                      color: Colors.blue,
                    ),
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
