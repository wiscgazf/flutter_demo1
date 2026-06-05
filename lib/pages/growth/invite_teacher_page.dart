import 'package:flutter/material.dart';

class InviteTeacherPage extends StatelessWidget {
  const InviteTeacherPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('邀请老师入驻'), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 头图
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Colors.orange, Colors.deepOrange]),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                children: [
                  Icon(Icons.card_giftcard, color: Colors.white, size: 56),
                  SizedBox(height: 12),
                  Text('推荐有奖', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('每邀请一位认证老师，获得10元奖励', style: TextStyle(color: Colors.white70, fontSize: 16)),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 奖励规则
            const Text('奖励规则', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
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
                  _RewardRow(icon: Icons.person_add, text: '邀请的老师完成注册 → 你获得 2元'),
                  SizedBox(height: 12),
                  _RewardRow(icon: Icons.verified, text: '老师通过身份审核 → 你获得 3元'),
                  SizedBox(height: 12),
                  _RewardRow(icon: Icons.task_alt, text: '老师完成第1单解答 → 你获得 5元'),
                  SizedBox(height: 12),
                  _RewardRow(icon: Icons.card_giftcard, text: '合计最高可得 10元/人，上不封顶'),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // 邀请方式
            const Text('邀请方式', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              children: [
                Expanded(
                  child: _InviteMethodCard(icon: Icons.share, label: '分享链接', onTap: () {}),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _InviteMethodCard(icon: Icons.qr_code, label: '二维码', onTap: () {}),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _InviteMethodCard(icon: Icons.content_copy, label: '复制口令', onTap: () {}),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // 我的邀请记录
            const Text('我的邀请记录', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _InviteRecord(name: '李明', status: '已完成', reward: '10元', date: '2026-05-20'),
            _InviteRecord(name: '王芳', status: '审核中', reward: '2元（进行中）', date: '2026-05-25'),
          ],
        ),
      ),
    );
  }
}

class _RewardRow extends StatelessWidget {
  final IconData icon;
  final String text;
  const _RewardRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 20, color: Colors.amber.shade700),
        const SizedBox(width: 8),
        Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
      ],
    );
  }
}

class _InviteMethodCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _InviteMethodCard({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.blue.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.blue.shade100),
        ),
        child: Column(
          children: [
            Icon(icon, color: Colors.blue, size: 32),
            const SizedBox(height: 8),
            Text(label, style: const TextStyle(fontWeight: FontWeight.w500)),
          ],
        ),
      ),
    );
  }
}

class _InviteRecord extends StatelessWidget {
  final String name;
  final String status;
  final String reward;
  final String date;
  const _InviteRecord({required this.name, required this.status, required this.reward, required this.date});

  @override
  Widget build(BuildContext context) {
    final isCompleted = status == '已完成';
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: isCompleted ? Colors.green.shade50 : Colors.orange.shade50,
          child: Icon(isCompleted ? Icons.check : Icons.hourglass_bottom, color: isCompleted ? Colors.green : Colors.orange),
        ),
        title: Text(name),
        subtitle: Text(date, style: const TextStyle(color: Colors.grey, fontSize: 13)),
        trailing: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(reward, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.blue)),
            Text(status, style: TextStyle(color: isCompleted ? Colors.green : Colors.orange, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
