import 'package:flutter/material.dart';

class FormsScreen extends StatefulWidget {
  @override
  _FormsScreenState createState() => _FormsScreenState();
}

class _FormsScreenState extends State<FormsScreen> {
  // متغيرات لحفظ القيم
  String? selectedDepartment;
  bool knowsFlutter = false;
  String? academicYear = "first";

  final List<String> departments = ["تقنية معلومات", "أمن سيبراني", "علوم حاسوب"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("التسجيل (Advanced Widgets)"), backgroundColor: Colors.indigo),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            // 1. Dropdown Button
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(5),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  isExpanded: true,
                  hint: Text("اختر القسم"),
                  value: selectedDepartment,
                  items: departments.map((String dept) {
                    return DropdownMenuItem<String>(
                      value: dept,
                      child: Text(dept),
                    );
                  }).toList(),
                  onChanged: (val) {
                    setState(() => selectedDepartment = val);
                  },
                ),
              ),
            ),
            SizedBox(height: 20),

            // 2. CheckboxListTile
            Card(
              child: CheckboxListTile(
                activeColor: Colors.indigo,
                title: Text("أجيد التعامل مع Flutter"),
                subtitle: Text("هل قمت بعمل مشاريع سابقة؟"),
                secondary: Icon(Icons.code),
                value: knowsFlutter,
                onChanged: (val) {
                  setState(() => knowsFlutter = val!);
                },
              ),
            ),
            SizedBox(height: 20),

            // 3. RadioListTile
            Text("المستوى الدراسي:", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            RadioListTile(
              title: Text("المستوى الأول"),
              value: "first",
              groupValue: academicYear,
              onChanged: (val) => setState(() => academicYear = val.toString()),
            ),
            RadioListTile(
              title: Text("المستوى الثاني"),
              value: "second",
              groupValue: academicYear,
              onChanged: (val) => setState(() => academicYear = val.toString()),
            ),
          ],
        ),
      ),
    );
  }
}