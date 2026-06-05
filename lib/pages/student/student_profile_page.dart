import 'package:flutter/material.dart';

class StudentProfilePage extends StatelessWidget {
  const StudentProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('我的信任档案'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 头部
            const Center(
              child: Column(
                children: [
                  CircleAvatar(radius: 40, backgroundColor: Colors.blue, child: Icon(Icons.person, size: 48, color: Colors.white)),
                  SizedBox(height: 12),
                  Text('焦急的XX同学', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  Text('高一 · 人教版', style: TextStyle(color: Colors.grey)),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // 统计数据
            Row(
              children: [
                Expanded(child: _InfoCard(icon: Icons.healing, label: '已完成急诊', value: '12次', color: Colors.blue)),
                const SizedBox(width: 12),
                Expanded(child: _InfoCard(icon: Icons.payment, label: '支付完成率', value: '100%', color: Colors.green)),
              ],
            ),
            const SizedBox(height: 12),
            // 徽章
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.amber.shade200),
              ),
              child: const Row(
                children: [
                  Text('🏅', style: TextStyle(fontSize: 32)),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('靠谱提问者', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                        Text('从不恶意评价 / 每次及时结尾款', style: TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            // 隐私设置
            const Text('隐私设置', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            SwitchListTile(
              title: const Text('对老师可见我的信任档案'),
              subtitle: const Text('开启后，老师更愿意接你的单'),
              value: true,
              onChanged: (v) {},
              secondary: const Icon(Icons.visibility),
            ),
            const SwitchListTile(
              title: Text('匿名求助'),
              subtitle: Text('老师看到你的昵称而非真实信息'),
              value: true,
              onChanged: null,
              secondary: Icon(Icons.visibility_off),
            ),
            const SizedBox(height: 24),
            // 历史记录摘要
            const Text('近期活动', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            _ActivityItem(icon: Icons.check_circle, text: '5月28日 完成一次数学急诊，评价10分', color: Colors.green),
            _ActivityItem(icon: Icons.payment, text: '5月28日 及时支付尾款 1.60元', color: Colors.blue),
            _ActivityItem(icon: Icons.star, text: '5月25日 获得"靠谱提问者"徽章', color: Colors.amber),
          ],
        ),
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _InfoCard({required this.icon, required this.label, required this.value, required this.color});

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
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 8),
          Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        ],
      ),
    );
  }
}

class _ActivityItem extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  const _ActivityItem({required this.icon, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: color),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }
}
