import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AnswerViewPage extends StatelessWidget {
  const AnswerViewPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('解答详情'), centerTitle: true),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 问题摘要
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.blue.shade50,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('我的问题', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
                        SizedBox(height: 8),
                        Text('二次函数 f(x)=ax²+bx+c 在区间[-1,2]上的最大值最小值怎么求？'),
                        SizedBox(height: 8),
                        Text('已付定金：0.40元', style: TextStyle(color: Colors.red, fontSize: 13)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  // 老师解答
                  const Text('老师解答', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  const Text('张老师 · 清华大学', style: TextStyle(color: Colors.grey)),
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.green.shade50,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: Colors.green.shade200),
                    ),
                    child: const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '好的同学，二次函数在闭区间上的最值问题我们分三步：\n\n'
                          '1. 先找到对称轴 x = -b/(2a)\n'
                          '2. 判断对称轴是否在区间内\n'
                          '3. 如果在区间内，最值可能在对称轴或端点处取得\n'
                          '   如果不在，最值就在端点处\n\n'
                          '具体来看你的题目...',
                          style: TextStyle(fontSize: 15, height: 1.6),
                        ),
                        SizedBox(height: 12),
                        // 模拟手写板截图
                        Card(
                          child: Padding(
                            padding: EdgeInsets.all(24),
                            child: Center(
                              child: Column(
                                children: [
                                  Icon(Icons.draw, size: 48, color: Colors.grey),
                                  SizedBox(height: 8),
                                  Text('[手写板迹/录屏]', style: TextStyle(color: Colors.grey)),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // 底部按钮
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 8, offset: const Offset(0, -2))],
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => context.push('/match/dispute'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('未解决，申诉'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => context.push('/student/payment-review'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('问题解决了，结尾款'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
