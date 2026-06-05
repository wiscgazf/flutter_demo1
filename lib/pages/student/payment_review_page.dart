import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PaymentReviewPage extends StatefulWidget {
  const PaymentReviewPage({super.key});

  @override
  State<PaymentReviewPage> createState() => _PaymentReviewPageState();
}

class _PaymentReviewPageState extends State<PaymentReviewPage> {
  int _rating = 0;
  final _tags = <String>{};
  bool _paid = false;

  final _availableTags = ['讲得清楚', '态度好', '有耐心', '速度快', '速度慢', '不够耐心'];

  void _pay() {
    setState(() => _paid = true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('尾款支付与评价'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 支付明细
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text('支付明细', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _PriceRow(label: '已付定金', amount: '0.40元', color: Colors.red),
                  const Divider(),
                  _PriceRow(label: '待结尾款', amount: '1.60元', color: Colors.blue),
                  const Divider(),
                  _PriceRow(label: '合计', amount: '2.00元', color: Colors.black, bold: true),
                ],
              ),
            ),
            const SizedBox(height: 24),

            if (!_paid) ...[
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _pay,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('支付尾款 1.60元', style: TextStyle(fontSize: 16)),
                ),
              ),
            ] else ...[
              // 评价区域
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  children: [
                    Icon(Icons.check_circle, color: Colors.green, size: 24),
                    SizedBox(width: 8),
                    Text('尾款支付成功！', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.green)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              const Text('请为老师评分', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              const Text('评价后即可继续发布新问题', style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 16),
              // 星级评价
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(10, (i) {
                  return GestureDetector(
                    onTap: () => setState(() => _rating = i + 1),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 2),
                      child: Icon(
                        i < _rating ? Icons.star : Icons.star_border,
                        size: 32,
                        color: i < _rating ? Colors.amber : Colors.grey.shade300,
                      ),
                    ),
                  );
                }),
              ),
              const SizedBox(height: 8),
              Center(
                child: Text(
                  _rating > 0 ? '${_rating}分' : '点击星星评分',
                  style: TextStyle(color: _rating > 0 ? Colors.amber : Colors.grey, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 16),
              // 标签
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _availableTags.map((tag) {
                  final selected = _tags.contains(tag);
                  return FilterChip(
                    label: Text(tag),
                    selected: selected,
                    onSelected: (v) {
                      setState(() {
                        if (v) { _tags.add(tag); } else { _tags.remove(tag); }
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _rating > 0 ? () => context.go('/home') : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.orange,
                    foregroundColor: Colors.white,
                  ),
                  child: const Text('提交评价，返回大厅', style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PriceRow extends StatelessWidget {
  final String label;
  final String amount;
  final Color color;
  final bool bold;
  const _PriceRow({required this.label, required this.amount, required this.color, this.bold = false});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(fontSize: 15, fontWeight: bold ? FontWeight.bold : null)),
          Text(amount, style: TextStyle(fontSize: 15, fontWeight: bold ? FontWeight.bold : null, color: color)),
        ],
      ),
    );
  }
}
