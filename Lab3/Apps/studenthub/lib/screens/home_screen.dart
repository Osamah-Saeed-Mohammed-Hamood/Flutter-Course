import 'package:flutter/material.dart';
import 'api_grid_screen.dart';
import 'forms_screen.dart';
import 'prefs_screen.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("تطبيق المحاضرة الرابعة"), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildNavButton(context, "واجهة API و GridView", Icons.api, Colors.teal, ApiGridScreen()),
            SizedBox(height: 15),
            _buildNavButton(context, "أدوات الإدخال (Forms)", Icons.check_box, Colors.indigo, FormsScreen()),
            SizedBox(height: 15),
            _buildNavButton(context, "التخزين المحلي (Prefs)", Icons.storage, Colors.pink, PrefsScreen()),
          ],
        ),
      ),
    );
  }

  Widget _buildNavButton(BuildContext context, String title, IconData icon, Color color, Widget page) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        padding: EdgeInsets.symmetric(vertical: 20),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      ),
      onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 28),
          SizedBox(width: 10),
          Text(title, style: TextStyle(fontSize: 18)),
        ],
      ),
    );
  }
}