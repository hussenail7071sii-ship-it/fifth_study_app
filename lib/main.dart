import 'package:flutter/material.dart';

void main() {
  runApp(const FifthStudyApp());
}

class FifthStudyApp extends StatelessWidget {
  const FifthStudyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'الخامس العلمي',
      theme: ThemeData.dark(useMaterial3: true),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('منصة الخامس العلمي')),
      body: const Center(
        child: Text(
          'أهلاً بك — بداية التطبيق جاهزة',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}
