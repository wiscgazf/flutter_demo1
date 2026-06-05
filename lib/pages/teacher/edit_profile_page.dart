import 'package:flutter/material.dart';

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});

  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('编辑资料'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('基本信息', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextFormField(
              initialValue: '张老师',
              decoration: const InputDecoration(labelText: '昵称', border: OutlineInputBorder()),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: '清华大学',
              decoration: const InputDecoration(
                labelText: '学校/机构',
                border: OutlineInputBorder(),
                helperText: '修改后需重新审核',
              ),
            ),
            const SizedBox(height: 16),
            const _SubjectEdit(),
            const SizedBox(height: 24),
            const Text('身份证明', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle, color: Colors.green),
                  SizedBox(width: 8),
                  Text('已认证 · 点击更新（需重新审核）'),
                ],
              ),
            ),
            const SizedBox(height: 24),
            const Text('语音自我介绍', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('"我是数学系大三学生，擅长帮人拆解压轴题"', style: TextStyle(fontStyle: FontStyle.italic)),
                        const SizedBox(height: 4),
                        Row(children: [
                          Icon(Icons.play_arrow, size: 16, color: Colors.blue),
                          Text('播放', style: TextStyle(color: Colors.blue, fontSize: 13)),
                          const SizedBox(width: 16),
                          Text('重新录制', style: TextStyle(color: Colors.red, fontSize: 13)),
                        ]),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('已提交审核，预计24小时内完成')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: const Text('保存修改', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SubjectEdit extends StatefulWidget {
  const _SubjectEdit();

  @override
  State<_SubjectEdit> createState() => _SubjectEditState();
}

class _SubjectEditState extends State<_SubjectEdit> {
  final _all = ['数学', '语文', '英语', '物理', '化学', '生物'];
  final _selected = {'数学', '物理'};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('擅长科目（修改需审核）', style: TextStyle(fontSize: 14)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: _all.map((s) => FilterChip(
            label: Text(s),
            selected: _selected.contains(s),
            onSelected: (v) {
              setState(() {
                if (v) { _selected.add(s); } else { _selected.remove(s); }
              });
            },
          )).toList(),
        ),
      ],
    );
  }
}
