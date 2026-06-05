import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_demo1/widgets/bottom_sheet_picker.dart';

class StudentRegisterPage extends StatefulWidget {
  const StudentRegisterPage({super.key});

  @override
  State<StudentRegisterPage> createState() => _StudentRegisterPageState();
}

class _StudentRegisterPageState extends State<StudentRegisterPage> {
  final _formKey = GlobalKey<FormState>();
  String _nickname = '焦急的XX同学';
  String _grade = '高一';
  String _textbook = '人教版';
  String _weakSubject = '数学';

  final _grades = ['小学一年级', '小学二年级', '小学三年级', '小学四年级', '小学五年级', '小学六年级', '初一', '初二', '初三', '高一', '高二', '高三'];
  final _textbooks = ['人教版', '北师大版', '苏教版', '沪教版', '浙教版', '湘教版'];
  final _subjects = ['数学', '语文', '英语', '物理', '化学', '生物', '历史', '地理', '政治'];

  Future<void> _pickOption(String title, List<String> options, String current, ValueChanged<String> onPicked) async {
    final result = await BottomSheetPicker.show<String>(
      context: context,
      title: title,
      options: options.map((o) => SheetOption(label: o, value: o)).toList(),
    );
    if (result != null) onPicked(result);
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('学生注册'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('完善信息，开始求助', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))
                  .animate().fadeIn(duration: 400.ms),
              const SizedBox(height: 24),
              TextFormField(
                initialValue: _nickname,
                decoration: InputDecoration(
                  labelText: '昵称',
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                  prefixIcon: const Icon(Icons.person),
                ),
                onSaved: (v) => _nickname = v ?? _nickname,
              ).animate().fadeIn(delay: 100.ms).slideX(begin: -10, end: 0),
              const SizedBox(height: 16),
              _PickerField(
                label: '年级',
                icon: Icons.school,
                value: _grade,
                onTap: () => _pickOption('选择年级', _grades, _grade, (v) => setState(() => _grade = v)),
              ).animate().fadeIn(delay: 150.ms).slideX(begin: -10, end: 0),
              const SizedBox(height: 16),
              _PickerField(
                label: '教材版本（选填）',
                icon: Icons.book,
                value: _textbook,
                onTap: () => _pickOption('选择教材版本', _textbooks, _textbook, (v) => setState(() => _textbook = v)),
              ).animate().fadeIn(delay: 200.ms).slideX(begin: -10, end: 0),
              const SizedBox(height: 16),
              _PickerField(
                label: '常困科目（选填）',
                icon: Icons.psychology,
                value: _weakSubject,
                onTap: () => _pickOption('选择科目', _subjects, _weakSubject, (v) => setState(() => _weakSubject = v)),
              ).animate().fadeIn(delay: 250.ms).slideX(begin: -10, end: 0),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.lock_outline, color: Colors.green, size: 20),
                    SizedBox(width: 8),
                    Expanded(
                      child: Text('承诺：不绑定真实姓名，手机号仅用于登录与支付', style: TextStyle(color: Colors.green, fontSize: 13)),
                    ),
                  ],
                ),
              ).animate().fadeIn(delay: 350.ms),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('完成注册，进入大厅', style: TextStyle(fontSize: 16)),
                ),
              ).animate().fadeIn(delay: 400.ms).slideY(begin: 10, end: 0),
            ],
          ),
        ),
      ),
    );
  }
}

class _PickerField extends StatelessWidget {
  final String label;
  final IconData icon;
  final String value;
  final VoidCallback onTap;
  const _PickerField({required this.label, required this.icon, required this.value, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey.shade600, size: 22),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                  const SizedBox(height: 2),
                  Text(value, style: const TextStyle(fontSize: 16)),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
