import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'halaman_login_screen.dart';

class HalamanProfilScreen extends StatefulWidget {
  const HalamanProfilScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _HalamanProfilScreenState createState() => _HalamanProfilScreenState();
}

class _HalamanProfilScreenState extends State<HalamanProfilScreen> {
  int love = 87;
  int like = 100;

  final String logoUrl =
      "https://upload.wikimedia.org/wikipedia/id/1/10/Universitas_Duta_Bangsa_logo.jpeg";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[50],
      appBar: AppBar(
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        toolbarHeight: 0,
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              GestureDetector(
                onTap: () {
                  setState(() {
                    like++;
                  });
                },
                child: CircleAvatar(
                  radius: 60,
                  backgroundImage: NetworkImage(logoUrl),
                  backgroundColor: Colors.grey[200],
                ),
              ),
              const SizedBox(height: 20),

              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                    icon: const Icon(Icons.favorite, color: Colors.red),
                    onPressed: () {
                      setState(() {
                        love++;
                      });
                    },
                  ),
                  Text(
                    '$love',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(width: 20),
                  IconButton(
                    icon: const Icon(Icons.thumb_up, color: Colors.amber),
                    onPressed: () {
                      setState(() {
                        like++;
                      });
                    },
                  ),
                  Text(
                    '$like',
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              const Text(
                "About Me",
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Lorem ipsum dolor sit amet\n"
                "Lorem ipsum dolor sit amet\n"
                "Lorem ipsum dolor sit amet\n",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.black87),
              ),

              const SizedBox(height: 30),

              ElevatedButton.icon(
                onPressed: () {
                  Get.offAll(() => const HalamanLoginScreen());

                  Get.snackbar(
                    "Logout",
                    "Kembali ke halaman login",
                    snackPosition: SnackPosition.BOTTOM,
                    backgroundColor: Colors.blue.shade100,
                    colorText: Colors.black,
                  );
                },
                icon: const Icon(Icons.home),
                label: const Text("Home"),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
