import 'package:flutter/material.dart';

import '../db/database_helper.dart';
import '../models/user_model.dart';
import '../widgets/user_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final DatabaseHelper _dbHelper = DatabaseHelper.instance;

  List<UserModel> _users = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() {
      _isLoading = true;
    });

    final users = await _dbHelper.getAllUsers();
    setState(() {
      _users = users;
      _isLoading = false;
    });
  }
    Future<void> _confirmEdit(UserModel user) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return Directionality(
        textDirection: TextDirection.rtl, // 👈 اتجاه الرسالة عربي
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('تأكيد التعديل'),
          content: Text(
            'هل تريد تعديل بيانات المستخدم:\n${user.username} ؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('نعم، تعديل'),
            ),
          ],
        ),
      );
    },
  );

  if (result == true) {
    await _showUserDialog(user: user);
  }
}

Future<void> _confirmDelete(UserModel user) async {
  final result = await showDialog<bool>(
    context: context,
    builder: (context) {
      return Directionality(
        textDirection: TextDirection.rtl, // 👈 اتجاه الرسالة عربي
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text('تأكيد الحذف'),
          content: Text(
            'هل أنت متأكد من حذف المستخدم:\n${user.username} ؟',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(false),
              child: const Text('إلغاء'),
            ),
            ElevatedButton(
              onPressed: () => Navigator.of(context).pop(true),
              child: const Text('نعم، حذف'),
            ),
          ],
        ),
      );
    },
  );

  if (result == true) {
    await _deleteUser(user);
  }
}

Future<void> _showUserDialog({UserModel? user}) async {
  final isEdit = user != null;

  final TextEditingController usernameController =
      TextEditingController(text: isEdit ? user.username : '');
  final TextEditingController passwordController =
      TextEditingController(text: isEdit ? user.password : '');

  await showDialog(
    context: context,
    builder: (context) {
      return Directionality(
        textDirection: TextDirection.rtl, // 👈 خلي كل شيء من اليمين لليسار
        child: AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(isEdit ? 'تعديل المستخدم' : 'إضافة مستخدم'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: usernameController,
                decoration: const InputDecoration(
                  labelText: 'اسم المستخدم',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: passwordController,
                decoration: const InputDecoration(
                  labelText: 'كلمة المرور',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              child: const Text('إلغاء'),
              onPressed: () => Navigator.of(context).pop(),
            ),
            ElevatedButton(
              child: const Text('حفظ'),
              onPressed: () async {
                final username = usernameController.text.trim();
                final password = passwordController.text.trim();

                if (username.isEmpty || password.isEmpty) {
                  // ممكن تضيف SnackBar أو رسالة خطأ هنا
                  return;
                }

                if (isEdit) {
                  final updatedUser = UserModel(
                    id: user!.id,
                    username: username,
                    password: password,
                  );
                  await _dbHelper.updateUser(updatedUser);
                } else {
                  final newUser = UserModel(
                    username: username,
                    password: password,
                  );
                  await _dbHelper.insertUser(newUser);
                }

                Navigator.of(context).pop();
                await _loadUsers();
              },
            ),
          ],
        ),
      );
    },
  );
}


  Future<void> _deleteUser(UserModel user) async {
    await _dbHelper.deleteUser(user.id!);
    await _loadUsers();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('UserVault'),
        centerTitle: true,
      ),
      body: _isLoading
        ? const Center(child: CircularProgressIndicator())
        : _users.isEmpty
            ? const Center(
                child: Text(
                  'لا يوجد مستخدمون بعد.\nاضغط على زر الإضافة (+).',
                  textAlign: TextAlign.center,
                ),
              )
            : Padding(
                padding: const EdgeInsets.all(8.0),
                child: ListView.builder(
                  itemCount: _users.length,
                  itemBuilder: (context, index) {
                    final user = _users[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: UserCard(
                        user: user,
                        onEdit: () => _confirmEdit(user),
                        onDelete: () => _confirmDelete(user),
                      ),
                    );
                  },
                ),
              ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showUserDialog(),
        child: const Icon(Icons.add),
        tooltip: 'إضافة مستخدم',
      ),
    );
  }
}

