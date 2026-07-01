import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import '../widgets/card.dart';
import 'generator.dart';
import 'scanner.dart';
import 'about.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  void _openPage(BuildContext context, Widget page) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => page));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("QR Studio"),
        actions: [
          IconButton(
            icon: const Icon(Icons.info_outline),
            tooltip: "About",
            onPressed: () {
              _openPage(context, const AboutPage());
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: AppTheme.primary,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Column(
                  children: [
                    Icon(
                      Icons.qr_code_2_rounded,
                      color: Colors.white,
                      size: 70,
                    ),
                    SizedBox(height: 16),
                    Text(
                      "QR Studio",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      "Generate dan Scan QR Code\nDalam Satu Aplikasi",
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, fontSize: 16),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              MenuCard(
                title: "Generate QR Code",
                subtitle: "Buat QR Code dari teks atau URL",
                icon: Icons.qr_code,
                color: Colors.blue,
                onTap: () {
                  _openPage(context, const GeneratorPage());
                },
              ),

              MenuCard(
                title: "Scan QR Code",
                subtitle: "Pindai QR Code menggunakan kamera",
                icon: Icons.qr_code_scanner,
                color: Colors.green,
                onTap: () {
                  _openPage(context, const ScannerPage());
                },
              ),

              const Spacer(),

              const SizedBox(height: 5),

              const Text(
                "Developed by Pandu Kartika Dewa",
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
