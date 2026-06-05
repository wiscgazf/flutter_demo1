import 'package:flutter/material.dart';

class RatingBoardPage extends StatelessWidget {
  const RatingBoardPage({super.key});

  final _recentRatings = const [10, 9, 10, 8, 10, 9, 10, 10, 9, 10];

  @override
  Widget build(BuildContext context) {
    final avg = _recentRatings.reduce((a, b) => a + b) / _recentRatings.length;

    return Scaffold(
      appBar: AppBar(title: const Text('评分与冻结看板'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 评分概况
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.blue, Colors.indigo]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text('近10条评价平均分', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  Text(
                    avg.toStringAsFixed(1),
                    style: const TextStyle(color: Colors.white, fontSize: 56, fontWeight: FontWeight.bold),
                  ),
                  const Text('/ 10', style: TextStyle(color: Colors.white70, fontSize: 18)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                    decoration: BoxDecoration(
                      color: avg >= 6 ? Colors.green : Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      avg >= 6 ? '✅ 评分正常，可正常接单' : '⚠️ 评分低于6分，冻结倒计时中',
                      style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 评分规则
            const Text('评分规则说明', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.orange.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.orange.shade200),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _RuleItem(icon: Icons.warning, text: '近10条评价平均分 < 6分：自动冻结，无法接单'),
                  SizedBox(height: 8),
                  _RuleItem(icon: Icons.timer, text: '冻结一周后可申请解冻'),
                  SizedBox(height: 8),
                  _RuleItem(icon: Icons.book, text: '解冻需重新学习平台规则（阅读+勾选）'),
                  SizedBox(height: 8),
                  _RuleItem(icon: Icons.trending_up, text: '再犯则冻结时间加倍（2周→4周→8周...）'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 近10条评价
            const Text('最近评价详情', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            ...List.generate(_recentRatings.length, (i) {
              final r = _recentRatings[i];
              return Card(
                margin: const EdgeInsets.only(bottom: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: r >= 8 ? Colors.green : r >= 6 ? Colors.orange : Colors.red,
                    child: Text('$r', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                  ),
                  title: Text('第${i + 1}条评价 · 匿名学生'),
                  subtitle: Text('2026-05-${28 - i}'),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: List.generate(5, (j) => Icon(
                      j < r ~/ 2 ? Icons.star : Icons.star_border,
                      size: 16, color: Colors.amber,
                    )),
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _RuleItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _RuleItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: Colors.orange),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );
  }
}
