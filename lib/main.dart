import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_mahasiswa_firebase/mahasiswa_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(); // TANPA options
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Mahasiswa Firebase',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const MahasiswaPage(),
    );
  }
}
