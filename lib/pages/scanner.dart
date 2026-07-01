import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:mobile_scanner/mobile_scanner.dart';
import 'package:url_launcher/url_launcher.dart';
import '../services/qr_scanner.dart';
import '../widgets/result.dart';

class ScannerPage extends StatefulWidget {
  const ScannerPage({super.key});

  @override
  State<ScannerPage> createState() => _ScannerPageState();
}

class _ScannerPageState extends State<ScannerPage> {
  final MobileScannerController controller = MobileScannerController();

  String result = "";
  bool hasScanned = false;

  Future<void> copyResult() async {
    if (result.isEmpty) return;

    await Clipboard.setData(ClipboardData(text: result));

    if (!mounted) return;

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Hasil berhasil disalin")));
  }

  Future<void> openUrl() async {
    if (result.isEmpty) return;

    String url = result.trim();

    if (!url.startsWith("http://") && !url.startsWith("https://")) {
      url = "https://$url";
    }

    final Uri uri = Uri.parse(url);

    try {
      final launched = await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

      if (!launched && mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Tidak dapat membuka URL")),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text("Error: $e")));
      }
    }
  }

  void onDetect(BarcodeCapture capture) {
    if (hasScanned) return;

    final Barcode barcode = capture.barcodes.first;

    final String? code = barcode.rawValue;

    if (code == null) return;

    setState(() {
      result = code;
      hasScanned = true;
    });

    controller.stop();
  }

  Future<void> scanAgain() async {
    setState(() {
      result = "";
      hasScanned = false;
    });

    await controller.start();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  Widget scannerWidget() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: SizedBox(
        height: 320,
        child: MobileScanner(controller: controller, onDetect: onDetect),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isUrl = QRScannerService.isUrl(result);

    return Scaffold(
      appBar: AppBar(title: const Text("Scan QR Code")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(15),
                child: Column(
                  children: [
                    scannerWidget(),

                    const SizedBox(height: 15),

                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              controller.toggleTorch();
                            },
                            icon: const Icon(Icons.flash_on),
                            label: const Text("Flash"),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              controller.switchCamera();
                            },
                            icon: const Icon(Icons.cameraswitch),
                            label: const Text("Camera"),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: QRResultCard(result: result),
            ),

            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: copyResult,
                    icon: const Icon(Icons.copy),
                    label: const Text("Copy"),
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: scanAgain,
                    icon: const Icon(Icons.restart_alt),
                    label: const Text("Scan Again"),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            if (isUrl)
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: openUrl,
                  icon: const Icon(Icons.open_in_browser),
                  label: const Text("Open URL"),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
