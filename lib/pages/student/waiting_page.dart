import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class WaitingPage extends StatelessWidget {
  const WaitingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('等待解答'), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(
                width: 80,
                height: 80,
                child: CircularProgressIndicator(strokeWidth: 4, color: Colors.orange),
              ),
              const SizedBox(height: 32),
              const Text('老师正在赶来', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              const Text('平均15分钟内回复', style: TextStyle(color: Colors.grey, fontSize: 16)),
              const SizedBox(height: 24),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.shade50,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('当前排队位置', style: TextStyle(fontSize: 14)),
                        Text('第 3 位', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.orange)),
                      ],
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('已付定金', style: TextStyle(fontSize: 14)),
                        Text('0.40元', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.red)),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              OutlinedButton.icon(
                onPressed: () {},
                icon: const Icon(Icons.notifications_active),
                label: const Text('催一下（今日免费1次）'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
                ),
              ),
              const SizedBox(height: 8),
              Text('后续催单 0.5元/次', style: TextStyle(color: Colors.grey.shade400, fontSize: 12)),
              const SizedBox(height: 24),
              TextButton(
                onPressed: () => context.go('/match/dispute'),
                child: const Text('取消订单并退款'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
