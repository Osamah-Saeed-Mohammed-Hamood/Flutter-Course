import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'views/home_view.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // [cite: 7] نستخدم GetMaterialApp بدلاً من MaterialApp لتفعيل ميزات GetX
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GetX Demo',
      // إعداد الثيم ليكون التصميم جذاب
      theme: ThemeData(
        useMaterial3: true,
        primarySwatch: Colors.deepPurple,
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        fontFamily: 'Segoe UI', // أو أي خط عربي تفضله
      ),
      // الصفحة الرئيسية
      home: const HomeView(),
      // إعدادات اللغة (اختياري لجعل التطبيق يبدأ من اليمين)
      locale: const Locale('ar'), 
    );
  }
}