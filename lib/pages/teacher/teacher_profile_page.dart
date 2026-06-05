import 'package:flutter/material.dart';

class TeacherProfilePage extends StatelessWidget {
  const TeacherProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('老师详情'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 头部信息
            Row(
              children: [
                const CircleAvatar(radius: 32, backgroundColor: Colors.orange, child: Icon(Icons.person, size: 36, color: Colors.white)),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('张老师', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                            decoration: BoxDecoration(
                              color: Colors.green.shade50,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(color: Colors.green),
                            ),
                            child: const Text('✅ 已通过身份核验', style: TextStyle(fontSize: 12, color: Colors.green)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 4),
                      const Text('清华大学 · 数学系大三', style: TextStyle(color: Colors.grey)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            // 统计数据
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _StatItem(label: '总接单量', value: '328'),
                _StatItem(label: '好评率', value: '9.6'),
                _StatItem(label: '预估解答', value: '~15分钟'),
              ],
            ),
            const SizedBox(height: 16),
            // 评分趋势
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Row(
                children: [
                  Text('最近一周评分趋势：', style: TextStyle(fontSize: 14)),
                  Text('📈 稳定', style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.green)),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 语音自我介绍
            const Text('语音自我介绍', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade50,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.play_circle_fill, size: 36, color: Colors.orange),
                  ),
                  const Expanded(child: Text('"我是数学系大三学生，擅长帮人拆解压轴题"', style: TextStyle(fontStyle: FontStyle.italic))),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // 历史评价
            const Text('历史学生评价', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _ReviewCard(rating: 10, comment: '讲得非常清楚，压轴题一下子就懂了', date: '2026-05-28'),
            _ReviewCard(rating: 9, comment: '态度很好，耐心地一步步引导', date: '2026-05-25'),
            _ReviewCard(rating: 8, comment: '速度有点慢，但内容讲得很到位', date: '2026-05-20'),
            const SizedBox(height: 16),
            // 冻结记录
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning_amber, color: Colors.red, size: 20),
                  SizedBox(width: 8),
                  Text('⚠️ 过去30天有1次冻结记录', style: TextStyle(color: Colors.red, fontSize: 13)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange,
                  foregroundColor: Colors.white,
                ),
                child: const Text('选择这位老师，发布急诊', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StatItem extends StatelessWidget {
  final String label;
  final String value;
  const _StatItem({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}

class _ReviewCard extends StatelessWidget {
  final int rating;
  final String comment;
  final String date;
  const _ReviewCard({required this.rating, required this.comment, required this.date});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    ...List.generate(5, (i) => Icon(
                      i < rating ~/ 2 ? Icons.star : Icons.star_border,
                      size: 16, color: Colors.amber,
                    )),
                    const SizedBox(width: 4),
                    Text('$rating分', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ],
                ),
                Text('匿名学生 · $date', style: const TextStyle(color: Colors.grey, fontSize: 12)),
              ],
            ),
            const SizedBox(height: 8),
            Text(comment, style: const TextStyle(fontSize: 14)),
          ],
        ),
      ),
    );
  }
}
