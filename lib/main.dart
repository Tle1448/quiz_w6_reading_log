import 'package:flutter/material.dart';

import 'screens/home_screen.dart';

void main() {
  runApp(const ReadingLogApp());
}

/// Widget หลักของแอป
class ReadingLogApp extends StatelessWidget {
  const ReadingLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Reading log',

      // กำหนด Theme ของแอป
      theme: ThemeData(
        colorSchemeSeed: Colors.teal,
        useMaterial3: true,
      ),

      // เริ่มต้นที่หน้า Home
      home: const HomeScreen(),
    );
  }
}