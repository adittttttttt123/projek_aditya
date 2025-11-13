import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'halaman_register_screen.dart';
import 'halaman_profil_screen.dart';

class HalamanLoginScreen extends StatefulWidget {
  const HalamanLoginScreen({super.key});

  @override
  State<HalamanLoginScreen> createState() => _HalamanLoginScreenState();
}

class _HalamanLoginScreenState extends State<HalamanLoginScreen> {
  final emailC = TextEditingController();
  final passC = TextEditingController();

  String? emailError;
  String? passError;

  void validateAndLogin() {
    setState(() {
      emailError = emailC.text.isEmpty ? "Email wajib diisi" : null;
      passError = passC.text.isEmpty ? "Password wajib diisi" : null;
    });

    if (emailError == null && passError == null) {
      
      Get.to(() => const HalamanProfilScreen());

      Get.snackbar(
        "Berhasil",
        "Login berhasil!",
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green.shade200,
        colorText: Colors.black,
        duration: const Duration(seconds: 2),
      );
    } else {

      Get.snackbar(
        "Error",
        "Email dan Password wajib diisi!",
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
                  onPressed: validateAndLogin,
                  child: const Text("Login"),
                ),
                const SizedBox(height: 10),

                GestureDetector(
                  onTap: () {
                    Get.to(() => const HalamanRegisterScreen());
                  },
                  child: const Text(
                    "Belum punya akun? Register",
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
