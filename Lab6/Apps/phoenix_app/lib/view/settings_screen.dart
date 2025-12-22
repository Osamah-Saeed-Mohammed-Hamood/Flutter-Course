import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/lang_controller.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    LangController langController = Get.find(); // [cite: 56] العثور على الكنترولر المحقون
    return Scaffold(
      appBar: AppBar(title: Text("settings".tr)),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          spacing: 20,
          children: [
            Text("change_lang".tr, style: const TextStyle(fontSize: 20)),
            ElevatedButton(
              onPressed: () => langController.changeLang("ar"), // [cite: 301]
              child: const Text("العربية"),
            ),
            ElevatedButton(
              onPressed: () => langController.changeLang("en"), // [cite: 306]
              child: const Text("English"),
            ),
          ],
        ),
      ),
    );
  }
}