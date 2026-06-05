import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_demo1/widgets/bottom_sheet_picker.dart';

class TeacherWorkspacePage extends StatefulWidget {
  const TeacherWorkspacePage({super.key});

  @override
  State<TeacherWorkspacePage> createState() => _TeacherWorkspacePageState();
}

class _TeacherWorkspacePageState extends State<TeacherWorkspacePage> {
  void _showMenu() async {
    final result = await BottomSheetPicker.show<String>(
      context: context,
      title: '',
      options: const [
        SheetOption(label: '编辑资料', value: 'profile', icon: Icons.person_outline),
        SheetOption(label: '退出登录', value: 'logout', icon: Icons.logout, color: Colors.red),
      ],
    );
    if (!mounted) return;
    if (result == 'profile') {
      context.push('/teacher/edit-profile');
    } else if (result == 'logout') {
      _logout();
    }
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('退出登录'),
        content: const Text('确定要退出登录吗？'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('取消')),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              GoRouter.of(context).go('/login');
            },
            child: const Text('确定退出', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('老师工作台'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_horiz),
            onPressed: _showMenu,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 评分与接单资格
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [Color(0xFF4A90D9), Color(0xFF357ABD)]),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: const Color(0xFF4A90D9).withValues(alpha: 0.3), blurRadius: 12, offset: const Offset(0, 4))],
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('当前综合评分', style: TextStyle(color: Colors.white70, fontSize: 13)),
                          SizedBox(height: 4),
                          Row(children: [
                            Text('9.6', style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.bold)),
                            Text(' / 10', style: TextStyle(color: Colors.white70, fontSize: 18)),
                          ]),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text('正常接单', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Align(
                    alignment: Alignment.centerLeft,
                    child: Text('✅ 评分 ≥ 6分，可正常接单', style: TextStyle(color: Colors.white70, fontSize: 12)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 20),

            // 今日统计
            Row(
              children: [
                Expanded(child: _MiniStat(label: '今日接单', value: '5', icon: Icons.assignment, color: Colors.green)),
                const SizedBox(width: 10),
                Expanded(child: _MiniStat(label: '待解答', value: '2', icon: Icons.pending, color: Colors.orange)),
                const SizedBox(width: 10),
                Expanded(child: _MiniStat(label: '待确认尾款', value: '3', icon: Icons.payment, color: Colors.blue)),
              ],
            ),
            const SizedBox(height: 24),

            Text('待解答的急诊单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade800)),
            const SizedBox(height: 12),
            _TaskCard(
              title: '二次函数最值问题',
              subtitle: '焦急的XX同学 · 异步解答',
              deposit: '0.40',
              onTap: () => context.push('/teacher/answer'),
            ),
            _TaskCard(
              title: '完形填空解题技巧',
              subtitle: '高三小王 · 异步解答',
              deposit: '0.40',
              onTap: () => context.push('/teacher/answer'),
            ),

            const SizedBox(height: 24),
            Text('待确认尾款的订单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.grey.shade800)),
            const SizedBox(height: 12),
            _TaskCard(
              title: '物理力学综合题',
              subtitle: '初二小李 · 已解答',
              deposit: '0.40',
              tail: '1.60',
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFFFF6B35),
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.dashboard), label: '工作台'),
          BottomNavigationBarItem(icon: Icon(Icons.assessment), label: '评分'),
          BottomNavigationBarItem(icon: Icon(Icons.account_balance_wallet), label: '结算'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: '我的'),
        ],
        onTap: (index) {
          switch (index) {
            case 1: context.push('/teacher/rating-board');
            case 2: context.push('/teacher/withdraw');
            case 3: context.push('/teacher/edit-profile');
          }
        },
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final Color color;
  const _MiniStat({required this.label, required this.value, required this.icon, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 6),
          Text(value, style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: color)),
          Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
        ],
      ),
    );
  }
}

class _TaskCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String deposit;
  final String? tail;
  final VoidCallback? onTap;
  const _TaskCard({required this.title, required this.subtitle, required this.deposit, this.tail, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600), maxLines: 1, overflow: TextOverflow.ellipsis),
                    const SizedBox(height: 4),
                    Text(subtitle, style: TextStyle(color: Colors.grey.shade500, fontSize: 12)),
                  ],
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text('定金 ¥$deposit', style: const TextStyle(color: Colors.red, fontSize: 13, fontWeight: FontWeight.w500)),
                  if (tail != null) ...[
                    const SizedBox(height: 2),
                    Text('尾款 ¥$tail', style: const TextStyle(color: Colors.blue, fontSize: 13, fontWeight: FontWeight.w500)),
                  ],
                ],
              ),
              if (onTap != null) const SizedBox(width: 4),
              if (onTap != null) Icon(Icons.chevron_right, color: Colors.grey.shade400, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
