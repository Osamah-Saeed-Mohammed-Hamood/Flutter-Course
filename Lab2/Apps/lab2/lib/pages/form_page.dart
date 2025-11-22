import 'package:flutter/material.dart';

class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameCtrl = TextEditingController();
  final TextEditingController _emailCtrl = TextEditingController();

  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Form(
        key: _formKey,
        child: ListView(
          children: [
            const Text('نموذج إدخال', style: TextStyle(fontSize: 22)),
            const SizedBox(height: 12),
            TextFormField(
              controller: _nameCtrl,
              textAlign: TextAlign.end,
              decoration: const InputDecoration(
                labelText: 'الاسم',
                hintText: 'أدخل اسمك هنا',
                icon: Icon(Icons.person),
                border: OutlineInputBorder(),
                filled: true,
                suffixIcon: Icon(Icons.check_circle_outline),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return 'الاسم مطلوب';
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _emailCtrl,
              keyboardType: TextInputType.emailAddress,
              textAlign: TextAlign.end,
              decoration: const InputDecoration(
                labelText: 'البريد الإلكتروني',
                hintText: 'example@mail.com',
                icon: Icon(Icons.email),
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.alternate_email),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) return 'البريد مطلوب';
                if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value.trim())) {
                  return 'البريد غير صالح';
                }
                return null;
              },
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('جاري الإرسال: ${_nameCtrl.text}')),
                  );
                }
              },
              child: const Text('إرسال'),
            ),
          ],
        ),
      ),
    );
  }
}