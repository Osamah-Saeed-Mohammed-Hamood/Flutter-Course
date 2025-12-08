import 'package:flutter/material.dart';

void main() {
  runApp(CVApp());
}

class CVApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "My CV",
      theme: ThemeData(primarySwatch: Colors.indigo),
      home: CVHomePage(),
    );
  }
}

class CVHomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("My Resume")),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [

            // صورة شخصية
            CircleAvatar(
              radius: 70,
              backgroundImage: AssetImage("assets/Profile.png"),
            ),
            SizedBox(height: 20),

            // الاسم
            Text(
              "Yusra Al-Rozame",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "Mobile Developer | Cybersecurity Student",
              style: TextStyle(fontSize: 16, color: Colors.grey[700]),
            ),

            SizedBox(height: 30),

            sectionTitle("Personal Information"),
            infoTile(Icons.email, "Email", "uosin@gmail.com"),
            infoTile(Icons.phone, "Phone", "+967 777 418 898"),
            infoTile(Icons.location_on, "Address", "Yemen - Ibb"),

            SizedBox(height: 30),

            // قسم المهارات
            sectionTitle("Skills"),
            skillTile("Flutter Development"),
            skillTile("Firebase"),
            skillTile("Cybersecurity Basics"),
            skillTile("UI/UX Design"),

            SizedBox(height: 30),

            // قسم التعليم
            sectionTitle("Education"),
            infoTile(Icons.school, "Bachelor in Cybersecurity", "2023 - Present"),

            SizedBox(height: 30),

            // قسم الخبرات
            sectionTitle("Experience"),
            infoTile(Icons.work, "Mobile App Projects", "Worked on many Flutter apps"),

          ],
        ),
      ),
    );
  }

  Widget sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget infoTile(IconData icon, String title, String subtitle) {
    return ListTile(
      leading: Icon(icon, color: Colors.indigo),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }

  Widget skillTile(String skill) {
    return ListTile(
      leading: Icon(Icons.check_circle, color: Colors.green),
      title: Text(skill),
    );
  }
}
