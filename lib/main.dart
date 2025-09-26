import 'package:flutter/material.dart';
import 'screens/home/home_screen.dart';

void main() async {
  // ทำให้แน่ใจว่า Plugin พร้อมใช้งานก่อนแอปเริ่ม
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Diary App',
      theme: ThemeData(
        // สีหลักของแอปพลิเคชัน (เขียว-ฟ้า)
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      home: const HomeScreen(),
    );
  }
}