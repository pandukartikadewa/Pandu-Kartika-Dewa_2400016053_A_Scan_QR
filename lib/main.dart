import 'package:flutter/material.dart';

import 'theme/app_theme.dart';
import 'pages/home.dart';

void main() {
  runApp(const QRStudioApp());
}

class QRStudioApp extends StatelessWidget {
  const QRStudioApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QR Studio',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: const HomePage(),
    );
  }
}
