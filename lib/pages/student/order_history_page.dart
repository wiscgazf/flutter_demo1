import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class OrderHistoryPage extends StatelessWidget {
  const OrderHistoryPage({super.key});

  final _orders = const [
    {'title': '数学·二次函数压轴题', 'teacher': '张老师', 'status': '已完成', 'deposit': '0.40', 'tail': '1.60', 'date': '2026-05-28'},
    {'title': '英语·完形填空技巧', 'teacher': '李老师', 'status': '待结尾款', 'deposit': '1.20', 'tail': '4.80', 'date': '2026-05-27'},
    {'title': '物理·力学综合题', 'teacher': '王老师', 'status': '待付定金', 'deposit': '2.00', 'tail': '8.00', 'date': '2026-05-26'},
    {'title': '化学·有机合成', 'teacher': '陈老师', 'status': '已付定金等待解答', 'deposit': '0.40', 'tail': '1.60', 'date': '2026-05-25'},
    {'title': '生物·遗传题', 'teacher': '张老师', 'status': '已完成', 'deposit': '0.40', 'tail': '1.60', 'date': '2026-05-20'},
  ];

  Color _statusColor(String status) {
    switch (status) {
      case '已完成': return Colors.green;
      case '待结尾款': return Colors.red;
      case '待付定金': return Colors.grey;
      default: return Colors.orange;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的急诊记录'), centerTitle: true),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _orders.length,
        itemBuilder: (context, index) {
          final o = _orders[index];
          final color = _statusColor(o['status']!);
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              onTap: () {
                if (o['status'] == '待结尾款') {
                  context.push('/student/payment-review');
                } else if (o['status'] == '已付定金等待解答') {
                  context.push('/student/waiting');
                }
              },
              borderRadius: BorderRadius.circular(12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Text(o['title']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                          decoration: BoxDecoration(
                            color: color.withValues(alpha: 0.1),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: color),
                          ),
                          child: Text(o['status']!, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        const Icon(Icons.person_outline, size: 16, color: Colors.grey),
                        const SizedBox(width: 4),
                        Text(o['teacher']!, style: const TextStyle(color: Colors.grey)),
                        const Spacer(),
                        Text(o['date']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text('定金 ${o['deposit']}元', style: const TextStyle(color: Colors.red, fontSize: 13)),
                        const SizedBox(width: 12),
                        Text('尾款 ${o['tail']}元', style: const TextStyle(color: Colors.blue, fontSize: 13)),
                        const Spacer(),
                        Icon(Icons.chevron_right, color: Colors.grey.shade400),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
