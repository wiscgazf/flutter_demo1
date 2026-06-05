import 'package:flutter/material.dart';

class WeeklyReportPage extends StatelessWidget {
  const WeeklyReportPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('周末急诊报告'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 报告头
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.indigo, Colors.blue]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Text('📊', style: TextStyle(fontSize: 48)),
                  SizedBox(height: 8),
                  Text('你的周末急诊报告', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('2026年6月第1周', style: TextStyle(color: Colors.white70)),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 本周数据
            const Text('本周数据', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(child: _ReportCard(icon: Icons.healing, value: '7', label: '急诊次数', color: Colors.blue)),
                const SizedBox(width: 12),
                Expanded(child: _ReportCard(icon: Icons.schedule, value: '15min', label: '平均响应', color: Colors.green)),
                const SizedBox(width: 12),
                Expanded(child: _ReportCard(icon: Icons.savings, value: '¥12.6', label: '本周花费', color: Colors.orange)),
              ],
            ),
            const SizedBox(height: 20),

            // 薄弱知识点
            const Text('薄弱知识点', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const _WeakPointCard(subject: '数学', topic: '二次函数', count: 3, level: '需加强'),
            const _WeakPointCard(subject: '英语', topic: '完形填空', count: 2, level: '一般'),
            const _WeakPointCard(subject: '物理', topic: '力学', count: 1, level: '已掌握'),
            const SizedBox(height: 20),

            // 进步趋势
            const Text('进步趋势', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              height: 150,
              decoration: BoxDecoration(
                color: Colors.green.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green.shade200),
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.trending_up, color: Colors.green, size: 40),
                    SizedBox(height: 8),
                    Text('你的提问效率在提升！', style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
                    Text('相比上周，解答满意度提升了 12%', style: TextStyle(color: Colors.grey, fontSize: 13)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),

            // 学习建议
            const Text('学习建议', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: const Column(
                children: [
                  _TipRow(icon: Icons.lightbulb, text: '建议多练习二次函数相关题型，可以查看知识库中的专题文章'),
                  SizedBox(height: 12),
                  _TipRow(icon: Icons.group, text: '考虑加入学习伙伴组队，与同学互相监督'),
                  SizedBox(height: 12),
                  _TipRow(icon: Icons.book, text: '你的错题本本周新增5道题，建议周末复习一遍'),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ReportCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;
  const _ReportCard({required this.icon, required this.value, required this.label, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}

class _WeakPointCard extends StatelessWidget {
  final String subject;
  final String topic;
  final int count;
  final String level;
  const _WeakPointCard({required this.subject, required this.topic, required this.count, required this.level});

  Color get _color => level == '需加强' ? Colors.red : level == '一般' ? Colors.orange : Colors.green;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: _color.withValues(alpha: 0.1), child: Icon(Icons.lightbulb, color: _color)),
        title: Text('$subject · $topic'),
        subtitle: Text('紧急提问 $count 次', style: const TextStyle(color: Colors.grey, fontSize: 13)),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: _color.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(level, style: TextStyle(color: _color, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}

class _TipRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _TipRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Colors.amber.shade700),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );
  }
}
