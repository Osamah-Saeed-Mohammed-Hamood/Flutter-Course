import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/app_controller.dart';
import 'second_view.dart';

class HomeView extends StatelessWidget {
  const HomeView({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    // حقن المتحكم في الذاكرة [cite: 96]
    final controller = Get.put(AppController());

    return Scaffold(
      appBar: AppBar(
        title: const Text("تطبيق المحاضرة السادسة"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // --- قسم مقارنة العدادات ---
            const Text("إدارة الحالة (State Management)", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            
            Row(
              children: [
                // 1. GetBuilder Card 
                Expanded(
                  child: GetBuilder<AppController>(
                    builder: (ctrl) => _buildCounterCard(
                      context,
                      "GetBuilder\n(Manual)",
                      "${ctrl.manualCounter}",
                      Colors.orange.shade100,
                      Colors.orange,
                      ctrl.incrementManual,
                    ),
                  ),
                ),
                const SizedBox(width: 15),
                // 2. Obx Card 
                Expanded(
                  child: Obx(() => _buildCounterCard(
                    context,
                    "Obx\n(Reactive)",
                    "${controller.reactiveCounter.value}",
                    Colors.blue.shade100,
                    Colors.blue,
                    controller.incrementReactive,
                  )),
                ),
              ],
            ),

            const SizedBox(height: 30),
            const Divider(),
            const Text("أدوات العرض (UI Helpers)", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),

            // أزرار الأدوات
            _buildActionBtn("عرض Snackbar", Icons.notifications, Colors.teal, controller.showMySnackbar),
            _buildActionBtn("عرض Dialog", Icons.warning, Colors.redAccent, controller.showMyDialog),
            _buildActionBtn("عرض BottomSheet", Icons.keyboard_arrow_up, Colors.purple, controller.showMyBottomSheet),

            const SizedBox(height: 30),
            const Divider(),
            const Text("إدارة المسارات (Routing)", 
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            
            // زر الانتقال للصفحة الثانية 
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.all(15),
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  // الانتقال باستخدام Get.to
                  Get.to(() => const SecondView(), transition: Transition.zoom); 
                },
                icon: const Icon(Icons.arrow_forward),
                label: const Text("الانتقال للصفحة الثانية (Get.to)"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // دالة مساعدة لتصميم كرت العداد
  Widget _buildCounterCard(BuildContext context, String title, String value, Color bgColor, Color btnColor, VoidCallback onTap) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.grey.withOpacity(0.2), blurRadius: 5, spreadRadius: 2)],
      ),
      child: Column(
        children: [
          Text(title, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          Text(value, style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
          const SizedBox(height: 10),
          CircleAvatar(
            backgroundColor: btnColor,
            child: IconButton(
              icon: const Icon(Icons.add, color: Colors.white),
              onPressed: onTap,
            ),
          )
        ],
      ),
    );
  }

  // دالة مساعدة لتصميم الأزرار
  Widget _buildActionBtn(String text, IconData icon, Color color, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        onTap: onTap,
        tileColor: color.withOpacity(0.1),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        leading: Icon(icon, color: color),
        title: Text(text, style: TextStyle(color: color, fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}