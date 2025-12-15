import 'package:flutter/material.dart';
import '../services/prefs_service.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController();
  final _phoneController = TextEditingController();

  final List<String> _departments = [
    'قسم الحاسوب',
    'قسم الشبكات',
    'قسم نظم المعلومات',
  ];

  String? _selectedDepartment;
  String _selectedLevel = 'المستوى الأول';
  String _selectedSection = 'الشعبة أ';
  bool _agreeSave = false;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    final data = await PrefsService.loadUserData();

    setState(() {
      _nameController.text = data[PrefsKeys.username] ?? '';
      _phoneController.text = data[PrefsKeys.phone] ?? '';
      _selectedDepartment = data[PrefsKeys.department];
      _selectedLevel = data[PrefsKeys.level] ?? _selectedLevel;
      _selectedSection = data[PrefsKeys.section] ?? _selectedSection;
      _agreeSave = data[PrefsKeys.agree] as bool? ?? false;
    });
  }

  Future<void> _saveData() async {
    if (!_agreeSave) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('يجب الموافقة على حفظ البيانات أولاً'),
        ),
      );
      return;
    }

    await PrefsService.saveUserData(
      username: _nameController.text,
      phone: _phoneController.text,
      department: _selectedDepartment ?? '',
      level: _selectedLevel,
      section: _selectedSection,
      agree: _agreeSave,
    );

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('تم حفظ البيانات بنجاح')),
    );
  }

  void _showDataDialog() async {
    final data = await PrefsService.loadUserData();

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('البيانات المخزنة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('الاسم: ${data[PrefsKeys.username] ?? '-'}'),
            Text('الجوال: ${data[PrefsKeys.phone] ?? '-'}'),
            Text('القسم: ${data[PrefsKeys.department] ?? '-'}'),
            Text('المستوى: ${data[PrefsKeys.level] ?? '-'}'),
            Text('الشعبة: ${data[PrefsKeys.section] ?? '-'}'),
            Text('موافقة الحفظ: ${data[PrefsKeys.agree] == true ? 'نعم' : 'لا'}'),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('بيانات الطالب (SharedPreferences)'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // الاسم
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'اسم الطالب',
              ),
            ),
            const SizedBox(height: 12),

            // الجوال
            TextField(
              controller: _phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'رقم الجوال',
              ),
            ),
            const SizedBox(height: 16),

            // DropdownButton: اختيار القسم
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: Colors.pink.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: DropdownButton<String>(
                isExpanded: true,
                value: _selectedDepartment,
                underline: const SizedBox.shrink(),
                hint: const Text('اختر قسم الكلية'),
                dropdownColor: Colors.white,
                iconEnabledColor: Colors.pink,
                items: _departments
                    .map(
                      (dept) => DropdownMenuItem(
                        value: dept,
                        child: Text(dept),
                      ),
                    )
                    .toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedDepartment = value;
                  });
                },
              ),
            ),
            const SizedBox(height: 16),

            // CheckboxListTile: الموافقة على الحفظ
            Card(
              child: CheckboxListTile(
                value: _agreeSave,
                onChanged: (value) {
                  setState(() {
                    _agreeSave = value ?? false;
                  });
                },
                title: const Text('أوافق على حفظ بياناتي في الجهاز'),
                subtitle: const Text('سيتم استخدام SharedPreferences لحفظ البيانات.'),
                secondary: const Icon(Icons.check_box),
                activeColor: Colors.pink,
                checkColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(horizontal: 16),
              ),
            ),

            const SizedBox(height: 16),

            // RadioListTile: اختيار المستوى
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ListTile(
                    title: Text('اختر المستوى'),
                  ),
                  RadioListTile<String>(
                    value: 'المستوى الأول',
                    groupValue: _selectedLevel,
                    onChanged: (value) {
                      setState(() => _selectedLevel = value!);
                    },
                    title: const Text('المستوى الأول'),
                    activeColor: Colors.pink,
                  ),
                  RadioListTile<String>(
                    value: 'المستوى الثاني',
                    groupValue: _selectedLevel,
                    onChanged: (value) {
                      setState(() => _selectedLevel = value!);
                    },
                    title: const Text('المستوى الثاني'),
                    activeColor: Colors.pink,
                  ),
                  RadioListTile<String>(
                    value: 'المستوى الثالث',
                    groupValue: _selectedLevel,
                    onChanged: (value) {
                      setState(() => _selectedLevel = value!);
                    },
                    title: const Text('المستوى الثالث'),
                    activeColor: Colors.pink,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 16),

            // RadioListTile: اختيار الشعبة
            Card(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ListTile(
                    title: Text('اختر الشعبة'),
                  ),
                  RadioListTile<String>(
                    value: 'الشعبة أ',
                    groupValue: _selectedSection,
                    onChanged: (value) {
                      setState(() => _selectedSection = value!);
                    },
                    title: const Text('الشعبة أ'),
                    activeColor: Colors.teal,
                  ),
                  RadioListTile<String>(
                    value: 'الشعبة ب',
                    groupValue: _selectedSection,
                    onChanged: (value) {
                      setState(() => _selectedSection = value!);
                    },
                    title: const Text('الشعبة ب'),
                    activeColor: Colors.teal,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // الأزرار
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: _saveData,
                    child: const Text('حفظ البيانات'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: OutlinedButton(
                    onPressed: _showDataDialog,
                    child: const Text('عرض البيانات'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
