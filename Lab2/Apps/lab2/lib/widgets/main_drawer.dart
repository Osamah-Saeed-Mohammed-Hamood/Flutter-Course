import 'package:flutter/material.dart';

class MainDrawer extends StatelessWidget {
  final Function(int) onTapLink;

  const MainDrawer({super.key, required this.onTapLink});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        children: [
          const UserAccountsDrawerHeader(
            currentAccountPicture: CircleAvatar(
              child: Icon(Icons.person, size: 36),
            ),
            accountName: Text('حسام القرمطي'),
            accountEmail: Text('hosamwaheeb103@gmail.com'),
            decoration: BoxDecoration(color: Colors.indigo),
          ),
          ListTile(
            leading: const Icon(Icons.home),
            title: const Text('الرئيسية'),
            subtitle: const Text('اذهب إلى الصفحة الرئيسية'),
            onTap: () {
              onTapLink(0); // تغيير المؤشر للصفر
              Navigator.pop(context); // إغلاق القائمة
            },
          ),
          ListTile(
            leading: const Icon(Icons.input),
            title: const Text('نموذج الإدخال'),
            onTap: () {
              onTapLink(1); // تغيير المؤشر للواحد
              Navigator.pop(context);
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.info),
            title: const Text('حول'),
            onTap: () {
              Navigator.pop(context);
              showAboutDialog(
                context: context,
                applicationName: 'مشروع المحاضرة الثانية',
              );
            },
          ),
        ],
      ),
    );
  }
}