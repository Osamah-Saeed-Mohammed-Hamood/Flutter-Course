import 'package:get/get.dart';
import 'package:flutter/material.dart';

class AppController extends GetxController {
  
  // --- القسم الأول: GetBuilder (Manual State Management) ---
  //  يحتاج دالة update لتحديث الواجهة
  int manualCounter = 0;

  void incrementManual() {
    manualCounter++;
    update(); // [cite: 78] دالة التحديث الضرورية لـ GetBuilder
  }

  // --- القسم الثاني: Obx (Reactive State Management) ---
  // [cite: 64, 80] نستخدم .obs لجعله مراقباً
  var reactiveCounter = 0.obs;

  void incrementReactive() {
    reactiveCounter.value++; 
    // لا نحتاج update() هنا، التحديث تلقائي 
  }

  // دالة لتجربة Snack bar 
  void showMySnackbar() {
    Get.snackbar(
      "تنبيه", 
      "هذا إشعار باستخدام GetX Snackbar",
      snackPosition: SnackPosition.BOTTOM, // [cite: 174]
      backgroundColor: Get.theme.primaryColor.withOpacity(0.8),
      colorText: Get.theme.colorScheme.onPrimary,
    );
  }

  // دالة لتجربة Dialog 
  void showMyDialog() {
    Get.defaultDialog(
      title: "تأكيد العملية",
      middleText: "هل أنت متأكد من تنفيذ هذا الإجراء؟",
      textConfirm: "نعم",
      textCancel: "إلغاء",
      confirmTextColor: Get.theme.colorScheme.onPrimary,
      onConfirm: () {
        Get.back(); // إغلاق الدايلوج
        print("Confirmed");
      },
    );
  }

  // دالة لتجربة BottomSheet 
  void showMyBottomSheet() {
    Get.bottomSheet(
      
      Get.theme.brightness == Brightness.dark 
      ? _buildSheetContent(Get.theme.colorScheme.surface) 
      : _buildSheetContent(Get.theme.colorScheme.surface),
      backgroundColor: Get.theme.scaffoldBackgroundColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
    );
  }
  
  // واجهة الـ BottomSheet
  dynamic _buildSheetContent(Color color) {
    return Container(
        height: 200,
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text("هذا هو BottomSheet", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            const Text("يمكنك وضع أي عناصر هنا"),
          ],
        ),
      );
  }
}