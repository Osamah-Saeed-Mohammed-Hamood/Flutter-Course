import 'package:flutter/material.dart';
import 'package:lab2/core/app_theme.dart';
import 'package:lab2/layout/home_shell.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'مشروع المحاضرة الثانية',
      debugShowCheckedModeBanner: false,
      // إجبار الاتجاه للعربية (RTL)
      home: const Directionality(
        textDirection: TextDirection.rtl,
        child: HomeShell(),
      ),
      themeMode: ThemeMode.system,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
    );
  }
}