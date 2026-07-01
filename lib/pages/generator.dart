import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import '../services/qr_generator.dart';
import '../widgets/button.dart';
import '../widgets/textfield.dart';
import 'dart:typed_data';
import 'package:permission_handler/permission_handler.dart';
import 'package:screenshot/screenshot.dart';
import 'package:gal/gal.dart';

class GeneratorPage extends StatefulWidget {
  const GeneratorPage({super.key});

  @override
  State<GeneratorPage> createState() => _GeneratorPageState();
}

class _GeneratorPageState extends State<GeneratorPage> {
  final TextEditingController controller = TextEditingController();
  final ScreenshotController screenshotController = ScreenshotController();

  String qrData = "";

  Future<void> downloadQR() async {
    if (qrData.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Generate QR terlebih dahulu.")),
      );
      return;
    }

    final image = await screenshotController.capture();

    if (image == null) return;

    await Gal.putImageBytes(
      image,
      name: "QR_${DateTime.now().millisecondsSinceEpoch}",
    );

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("QR berhasil disimpan.")));
  }

  void generateQR() {
    if (!QRGeneratorService.validate(controller.text)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Masukkan teks terlebih dahulu.")),
      );

      return;
    }

    setState(() {
      qrData = QRGeneratorService.generate(controller.text);
    });
  }

  void clearQR() {
    controller.clear();

    setState(() {
      qrData = "";
    });
  }

  void copyText() {
    if (qrData.isEmpty) return;

    Clipboard.setData(ClipboardData(text: qrData));

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Teks berhasil disalin.")));
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget buildQRCard() {
    if (qrData.isEmpty) {
      return Container(
        height: 260,
        alignment: Alignment.center,
        child: const Text(
          "QR Code akan muncul di sini",
          style: TextStyle(color: Colors.grey),
        ),
      );
    }

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Screenshot(
            controller: screenshotController,
            child: Container(
              color: Colors.white,
              padding: const EdgeInsets.all(15),
              child: QrImageView(
                data: qrData,
                version: QrVersions.auto,
                size: 220,
                backgroundColor: Colors.white,
              ),
            ),
          ),
          const SizedBox(height: 20),
          SelectableText(qrData, textAlign: TextAlign.center),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Generate QR Code")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.qr_code_2, size: 60, color: Colors.blue),
                    const SizedBox(height: 15),
                    const Text(
                      "Masukkan URL",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    CustomTextField(
                      controller: controller,
                      hint: "Masukkan URL disini...",
                    ),
                    const SizedBox(height: 20),
                    CustomButton(
                      text: "Generate QR",
                      icon: Icons.auto_awesome,
                      onPressed: generateQR,
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 25),

            Card(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: buildQRCard(),
              ),
            ),

            const SizedBox(height: 20),

            Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: copyText,
                        icon: const Icon(Icons.copy),
                        label: const Text("Copy"),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: clearQR,
                        icon: const Icon(Icons.delete_outline),
                        label: const Text("Clear"),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: downloadQR,
                    icon: const Icon(Icons.download),
                    label: const Text("Download QR Code"),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
