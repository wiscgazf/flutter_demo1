import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class TeacherRegisterPage extends StatefulWidget {
  const TeacherRegisterPage({super.key});

  @override
  State<TeacherRegisterPage> createState() => _TeacherRegisterPageState();
}

class _TeacherRegisterPageState extends State<TeacherRegisterPage> {
  final _formKey = GlobalKey<FormState>();
  bool _submitted = false;

  void _submit() {
    if (_formKey.currentState!.validate()) {
      setState(() => _submitted = true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('老师注册'), centerTitle: true),
      body: _submitted ? _buildReviewStatus() : _buildForm(),
    );
  }

  Widget _buildReviewStatus() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.hourglass_bottom, size: 80, color: Colors.orange),
            const SizedBox(height: 24),
            const Text(
              '审核中',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              '预计24小时内完成审核',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
            const SizedBox(height: 8),
            const Text(
              '审核通过后您将获得"认证老师"标识',
              style: TextStyle(color: Colors.blue),
            ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () => context.go('/teacher/workspace'),
              child: const Text('先去工作台'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildForm() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Form(
        key: _formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('建立可信身份', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('以下信息全部需要进行审核，请如实填写',
                style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 24),
            TextFormField(
              decoration: const InputDecoration(
                labelText: '真实姓名 *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.badge),
              ),
              validator: (v) => (v == null || v.isEmpty) ? '必填' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: '身份证号 *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.credit_card),
                hintText: '仅平台风控，不展示给学生',
              ),
              validator: (v) => (v == null || v.isEmpty) ? '必填' : null,
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: '学校/机构名称 *',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.account_balance),
              ),
              validator: (v) => (v == null || v.isEmpty) ? '必填' : null,
            ),
            const SizedBox(height: 16),
            const _UploadSection(label: '身份证明（学生证/教师证/工牌/录取通知书）'),
            const SizedBox(height: 16),
            const _SubjectSelection(),
            const SizedBox(height: 16),
            const _VoiceIntroSection(),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: _submit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: const Text('提交审核', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _UploadSection extends StatelessWidget {
  final String label;
  const _UploadSection({required this.label});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('$label *', style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Container(
          width: double.infinity,
          height: 100,
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300, style: BorderStyle.solid),
            borderRadius: BorderRadius.circular(8),
            color: Colors.grey.shade50,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.cloud_upload_outlined, size: 32, color: Colors.grey.shade400),
              const SizedBox(height: 4),
              Text('点击上传图片（自动打水印）', style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
            ],
          ),
        ),
      ],
    );
  }
}

class _SubjectSelection extends StatefulWidget {
  const _SubjectSelection();

  @override
  State<_SubjectSelection> createState() => _SubjectSelectionState();
}

class _SubjectSelectionState extends State<_SubjectSelection> {
  final _allSubjects = ['数学', '语文', '英语', '物理', '化学', '生物', '历史', '地理', '政治'];
  final _selected = <String>{};

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('擅长科目 *', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          runSpacing: 4,
          children: _allSubjects.map((s) {
            final isSelected = _selected.contains(s);
            return FilterChip(
              label: Text(s),
              selected: isSelected,
              onSelected: (v) {
                setState(() {
                  if (v) { _selected.add(s); } else { _selected.remove(s); }
                });
              },
            );
          }).toList(),
        ),
      ],
    );
  }
}

class _VoiceIntroSection extends StatefulWidget {
  const _VoiceIntroSection();

  @override
  State<_VoiceIntroSection> createState() => _VoiceIntroSectionState();
}

class _VoiceIntroSectionState extends State<_VoiceIntroSection> {
  bool _recorded = false;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('语音自我介绍 *', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
        const SizedBox(height: 4),
        const Text('例如："我是数学系大三学生，擅长帮人拆解压轴题"',
            style: TextStyle(color: Colors.grey, fontSize: 12)),
        const SizedBox(height: 8),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton.icon(
            onPressed: () => setState(() => _recorded = !_recorded),
            icon: Icon(_recorded ? Icons.mic : Icons.mic_none, color: _recorded ? Colors.red : null),
            label: Text(_recorded ? '已录制（点击重录）' : '开始录制'),
          ),
        ),
      ],
    );
  }
}
