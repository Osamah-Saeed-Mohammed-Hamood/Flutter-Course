import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class PrefsScreen extends StatefulWidget {
  @override
  _PrefsScreenState createState() => _PrefsScreenState();
}

class _PrefsScreenState extends State<PrefsScreen> {
  final PrefsService _prefsService = PrefsService();
  String displayData = "لا توجد بيانات محفوظة";
  TextEditingController _nameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("الإعدادات (Shared Prefs)"), backgroundColor: Colors.pink),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: "أدخل اسم المستخدم",
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton.icon(
                    icon: Icon(Icons.save),
                    label: Text("حفظ"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.green),
                    onPressed: () async {
                      await _prefsService.saveUserData(_nameController.text, true);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("تم الحفظ!")));
                    },
                  ),
                  ElevatedButton.icon(
                    icon: Icon(Icons.download),
                    label: Text("استرجاع"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
                    onPressed: () async {
                      var data = await _prefsService.getUserData();
                      setState(() {
                        displayData = "الاسم: ${data['username']}\nطالب: ${data['isStudent']}";
                      });
                    },
                  ),
                  ElevatedButton.icon(
                    icon: Icon(Icons.delete),
                    label: Text("حذف"),
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                    onPressed: () async {
                      await _prefsService.clearData();
                      setState(() {
                        displayData = "تم حذف البيانات";
                        _nameController.clear();
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 30),
              Container(
                padding: EdgeInsets.all(15),
                color: Colors.pink[50],
                child: Text(displayData, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}