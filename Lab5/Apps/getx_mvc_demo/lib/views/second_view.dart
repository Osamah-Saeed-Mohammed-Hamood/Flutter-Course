import 'package:flutter/material.dart';
import 'package:get/get.dart';

class SecondView extends StatelessWidget {
  const SecondView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple.shade50,
      appBar: AppBar(title: const Text("الصفحة الثانية")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 20),
            const Text("أنت الآن في الصفحة الثانية", style: TextStyle(fontSize: 20)),
            const SizedBox(height: 40),
            
            // زر الرجوع للخلف 
            ElevatedButton(
              onPressed: () => Get.back(),
              child: const Text("رجوع (Get.back)"),
            ),
            
            const SizedBox(height: 10),
            
            // زر الإغلاق والعودة وحذف كل شيء 
            TextButton(
              onPressed: () => Get.offAllNamed('/'), // العودة للرئيسية وحذف السجل
              child: const Text("تسجيل خروج (Get.offAll)"),
            ),
          ],
        ),
      ),
    );
  }
}