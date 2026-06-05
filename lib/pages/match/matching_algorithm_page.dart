import 'package:flutter/material.dart';

class MatchingAlgorithmPage extends StatelessWidget {
  const MatchingAlgorithmPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('匹配算法说明'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('系统如何匹配老师？', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('我们的匹配算法旨在为学生找到最合适的老师，同时让高分老师获得更多订单。',
                style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 24),

            _AlgorithmStep(
              number: '1',
              title: '同年级 + 同教材优先',
              desc: '系统优先匹配与学生同一年级、使用相同教材版本的老师，确保老师熟悉学生正在学习的内容。',
              icon: Icons.school,
            ),
            _AlgorithmStep(
              number: '2',
              title: '高分老师优先',
              desc: '在同年级同教材的老师中，综合评分高的老师将优先接到订单。这激励老师持续提供高质量解答。',
              icon: Icons.star,
            ),
            _AlgorithmStep(
              number: '3',
              title: '响应速度加权',
              desc: '历史平均解答时间短的老师获得额外加权，帮助学生更快地得到解答。',
              icon: Icons.speed,
            ),
            _AlgorithmStep(
              number: '4',
              title: '分散分配',
              desc: '为避免单个老师负担过重，系统会考虑老师当前待解答订单数量，适当分散分配。',
              icon: Icons.balance,
            ),

            const SizedBox(height: 24),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.lightbulb, color: Colors.blue),
                    SizedBox(width: 8),
                    Text('给老师的提示', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue, fontSize: 16)),
                  ]),
                  SizedBox(height: 8),
                  Text('保持高评分、快速响应，您将被系统优先推荐给更多学生。'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AlgorithmStep extends StatelessWidget {
  final String number;
  final String title;
  final String desc;
  final IconData icon;
  const _AlgorithmStep({required this.number, required this.title, required this.desc, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: Colors.orange,
            child: Text(number, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [Icon(icon, size: 20, color: Colors.blue), const SizedBox(width: 8), Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))]),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: Colors.grey, fontSize: 14)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
