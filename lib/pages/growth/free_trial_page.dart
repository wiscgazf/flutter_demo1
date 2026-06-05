import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FreeTrialPage extends StatelessWidget {
  const FreeTrialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('免费体验'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 头图
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.green, Colors.teal]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.rocket_launch, color: Colors.white, size: 56),
                  SizedBox(height: 12),
                  Text('免费体验1次', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('无需注册，立即体验异步解答', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 体验说明
            const Text('免费体验说明', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              child: const Column(
                children: [
                  _TrialInfo(icon: Icons.check_circle, text: '免费体验1次异步解答（文字+图片）'),
                  SizedBox(height: 12),
                  _TrialInfo(icon: Icons.check_circle, text: '无需注册登录，直接提问'),
                  SizedBox(height: 12),
                  _TrialInfo(icon: Icons.cancel, text: '体验版不支持语音/视频通话'),
                  SizedBox(height: 12),
                  _TrialInfo(icon: Icons.cancel, text: '体验版的解答不享受质量保障'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 输入问题
            const Text('输入你的问题', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            TextField(
              maxLines: 4,
              decoration: const InputDecoration(
                hintText: '请描述你的问题...',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.image),
              label: const Text('添加图片（可选）'),
            ),
            const SizedBox(height: 24),

            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('问题已提交！预计15分钟内回复')),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
                child: const Text('免费提交问题', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: TextButton(
                onPressed: () => context.push('/auth/role-selection'),
                child: const Text('体验不错？注册解锁更多功能'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _TrialInfo extends StatelessWidget {
  final IconData icon;
  final String text;
  const _TrialInfo({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.blue),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );
  }
}
