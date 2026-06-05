import 'package:flutter/material.dart';

class WithdrawPage extends StatelessWidget {
  const WithdrawPage({super.key});

  final _pendingOrders = const [
    {'title': '物理力学', 'student': '初二小李', 'tail': '1.60', 'date': '2026-05-28'},
    {'title': '化学有机', 'student': '高二小张', 'tail': '4.80', 'date': '2026-05-27'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('提现与结算'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 余额卡片
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.green, Colors.teal]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  const Text('可提现金额', style: TextStyle(color: Colors.white70, fontSize: 14)),
                  const SizedBox(height: 8),
                  const Text('¥ 128.50', style: TextStyle(color: Colors.white, fontSize: 42, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _AmountItem(label: '定金收入', amount: '45.20'),
                      _AmountItem(label: '尾款收入', amount: '83.30'),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text('平台服务费 20%', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 提现按钮
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.account_balance_wallet),
                label: const Text('提现到微信/支付宝（单笔≥10元）'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
            ),
            const SizedBox(height: 24),

            // 待结算尾款
            const Text('待结算尾款的订单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text('学生未付尾款，等待系统自动扣款（超过7天自动结算）',
                style: TextStyle(color: Colors.grey, fontSize: 13)),
            const SizedBox(height: 12),
            ..._pendingOrders.map((o) => Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: ListTile(
                leading: const CircleAvatar(
                  backgroundColor: Colors.orange,
                  child: Icon(Icons.hourglass_bottom, color: Colors.white),
                ),
                title: Text(o['title']!),
                subtitle: Text('${o['student']} · ${o['date']}'),
                trailing: Text('¥${o['tail']}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blue)),
              ),
            )),
            const SizedBox(height: 24),

            // 结算记录
            const Text('近期结算记录', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _SettlementItem(date: '2026-05-30', amount: '32.00', type: '提现', status: '已到账'),
            _SettlementItem(date: '2026-05-25', amount: '16.50', type: '尾款结算', status: '已结算'),
            _SettlementItem(date: '2026-05-20', amount: '48.00', type: '提现', status: '已到账'),
          ],
        ),
      ),
    );
  }
}

class _AmountItem extends StatelessWidget {
  final String label;
  final String amount;
  const _AmountItem({required this.label, required this.amount});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text('¥$amount', style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
        Text(label, style: const TextStyle(color: Colors.white70, fontSize: 12)),
      ],
    );
  }
}

class _SettlementItem extends StatelessWidget {
  final String date;
  final String amount;
  final String type;
  final String status;
  const _SettlementItem({required this.date, required this.amount, required this.type, required this.status});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: Icon(status == '已到账' ? Icons.check_circle : Icons.check, color: Colors.green),
        title: Text(type),
        subtitle: Text(date),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text('¥$amount', style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(status, style: const TextStyle(color: Colors.green, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
