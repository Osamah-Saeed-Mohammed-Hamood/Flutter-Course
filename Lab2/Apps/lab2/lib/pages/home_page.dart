import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('مرحبًا بك في الصفحة الرئيسية', style: TextStyle(fontSize: 20)),
          const SizedBox(height: 12),
          ElevatedButton.icon(
            onPressed: () => Scaffold.of(context).openEndDrawer(),
            icon: const Icon(Icons.menu_open),
            label: const Text('فتح القائمة اليمنى (endDrawer)'),
          ),
        ],
      ),
    );
  }
}