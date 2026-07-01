import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tentang Aplikasi")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),

            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.blue.shade100,
              child: const Icon(Icons.qr_code_2, size: 70, color: Colors.blue),
            ),

            const SizedBox(height: 20),

            const Text(
              "QR Studio",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            const SizedBox(height: 30),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: const [
                    ListTile(
                      leading: Icon(Icons.qr_code),
                      title: Text("Generate QR Code"),
                      subtitle: Text("Membuat QR Code dari teks atau URL."),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.qr_code_scanner),
                      title: Text("Scan QR Code"),
                      subtitle: Text("Memindai QR Code menggunakan kamera."),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.copy),
                      title: Text("Copy Result"),
                      subtitle: Text("Menyalin hasil generate maupun scan."),
                    ),

                    Divider(),

                    ListTile(
                      leading: Icon(Icons.open_in_browser),
                      title: Text("Open URL"),
                      subtitle: Text("Membuka hasil scan jika berupa tautan."),
                    ),

                    Divider(),
                    ListTile(
                      leading: Icon(Icons.save),
                      title: Text("Save QR Image"),
                      subtitle: Text(
                        "Menyimpan hasil generate QR Code ke galeri.",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              "Developed by Pandu Kartika Dewa",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
