import 'package:flutter/material.dart';
import 'package:quis_123230051/screen/login_page.dart'; 
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: LoginPage(), // halaman pertama aplikasi
    );
  }
}
