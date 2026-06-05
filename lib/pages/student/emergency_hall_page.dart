import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_demo1/widgets/bottom_sheet_picker.dart';
import 'package:flutter_demo1/widgets/keep_alive_wrap.dart';
import 'package:go_router/go_router.dart';

class EmergencyHallPage extends StatefulWidget {
  const EmergencyHallPage({super.key});

  @override
  State<EmergencyHallPage> createState() => _EmergencyHallPageState();
}

class _EmergencyHallPageState extends State<EmergencyHallPage> {
  bool _isFullyCollapsed = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  void _showMenu() async {
    final result = await BottomSheetPicker.show<String>(
      context: context,
      title: '',
      options: const [
        SheetOption(
          label: '我的档案',
          value: 'profile',
          icon: Icons.person_outline,
        ),
        SheetOption(label: '急诊记录', value: 'history', icon: Icons.receipt_long),
        SheetOption(
          label: 'Demo4 Page',
          value: 'demo4',
          icon: Icons.receipt_long,
        ),
        SheetOption(
          label: '退出登录',
          value: 'logout',
          icon: Icons.logout,
          color: Colors.red,
        ),
      ],
    );
    if (!mounted) return;
    if (result == 'profile') {
      context.push('/student/profile');
    } else if (result == 'history') {
      context.push('/student/order-history');
    } else if (result == 'demo4') {
      context.pushNamed('Demo4');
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
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('取消'),
          ),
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
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        body: NotificationListener<ScrollNotification>(
          onNotification: (notification) {
            final isCollapsed = notification.metrics.pixels >= 160;
            if (isCollapsed != _isFullyCollapsed) {
              setState(() => _isFullyCollapsed = isCollapsed);
            }
            return false;
          },
          child: ExtendedNestedScrollView(
            onlyOneScrollInBody: true,
            floatHeaderSlivers: true,
            headerSliverBuilder: (context, innerBoxIsScrolled) => [
              SliverOverlapAbsorber(
                handle: ExtendedNestedScrollView.sliverOverlapAbsorberHandleFor(
                  context,
                ),
                sliver: SliverAppBar(
                  backgroundColor: const Color(0xFFFF6B35),
                  title: _isFullyCollapsed
                      ? const Text(
                          '急诊大厅',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                          ),
                        )
                      : null,
                  expandedHeight: 160,
                  flexibleSpace: FlexibleSpaceBar(
                    background: Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFFF6B35),
                            Color(0xFFFF8C5A),
                            Color(0xFFFFB088),
                          ],
                        ),
                      ),
                      child: SafeArea(
                        child: Padding(
                          padding: const EdgeInsets.only(
                            left: 20,
                            top: 12,
                            bottom: 20,
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Text(
                                '急诊大厅',
                                style: TextStyle(
                                  fontSize: 32,
                                  fontWeight: FontWeight.w800,
                                  color: Colors.white,
                                  letterSpacing: 2,
                                  shadows: [
                                    Shadow(
                                      color: Colors.black.withValues(
                                        alpha: 0.15,
                                      ),
                                      blurRadius: 8,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(height: 6),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 4,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.white.withValues(alpha: 0.25),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Text(
                                  '一键发布，名师速达',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  pinned: true,
                  floating: false,
                  actions: [
                    IconButton(
                      icon: const Icon(Icons.more_horiz, color: Colors.white),
                      onPressed: _showMenu,
                    ).animate().fadeIn(delay: 200.ms),
                  ],
                  bottom: PreferredSize(
                    preferredSize: const Size.fromHeight(52),
                    child: Container(
                      color: Colors.white,
                      child: TabBar(
                        indicatorSize: TabBarIndicatorSize.label,
                        indicator: BoxDecoration(
                          color: const Color(0xFFFF6B35).withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        dividerColor: Colors.transparent,
                        labelColor: const Color(0xFFFF6B35),
                        unselectedLabelColor: Colors.grey.shade500,
                        labelStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                        unselectedLabelStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        indicatorPadding: const EdgeInsets.symmetric(
                          horizontal: 0,
                          vertical: 6,
                        ),
                        tabs: const [
                          Tab(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.flash_on, size: 18),
                                  SizedBox(width: 4),
                                  Text('快速发布'),
                                ],
                              ),
                            ),
                          ),
                          Tab(
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Icon(Icons.people, size: 18),
                                  SizedBox(width: 4),
                                  Text('名师挑选'),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
            body: TabBarView(
              children: [
                KeepAliveWrap(child: _QuickPublishTab()),
                KeepAliveWrap(child: _TeacherListTab()),
              ],
            ),
          ),
        ),
        floatingActionButton:
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFFF6B35).withValues(alpha: 0.4),
                    blurRadius: 16,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: FloatingActionButton.extended(
                onPressed: () => context.push('/student/publish'),
                icon: const Icon(Icons.add_rounded),
                label: const Text(
                  '发布急诊',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15),
                ),
                backgroundColor: const Color(0xFFFF6B35),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(28),
                ),
              ),
            ).animate().slideY(
              begin: 1,
              end: 0,
              duration: 500.ms,
              curve: Curves.easeOut,
            ),
      ),
    );
  }
}

class _QuickPublishTab extends StatelessWidget {
  const _QuickPublishTab();

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverOverlapInjector(
          handle: ExtendedNestedScrollView.sliverOverlapAbsorberHandleFor(
            context,
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // 统计卡片行
                Row(
                  children: [
                    Expanded(
                      child: _StatCard(
                        icon: Icons.check_circle_outline,
                        label: '今日解答',
                        value: '128',
                        color: const Color(0xFF4CAF50),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.timer_outlined,
                        label: '平均响应',
                        value: '8min',
                        color: const Color(0xFFFF9800),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _StatCard(
                        icon: Icons.star_outline,
                        label: '好评率',
                        value: '99%',
                        color: const Color(0xFF2196F3),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // 快速发布主卡片
                GestureDetector(
                  onTap: () => context.push('/student/publish'),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 28,
                      horizontal: 24,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFFF6B35), Color(0xFFFF8C5A)],
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(
                            0xFFFF6B35,
                          ).withValues(alpha: 0.35),
                          blurRadius: 20,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 52,
                          height: 52,
                          decoration: BoxDecoration(
                            color: Colors.white.withValues(alpha: 0.25),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: const Icon(
                            Icons.bolt_rounded,
                            size: 30,
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '快速发布急诊',
                                style: TextStyle(
                                  fontSize: 20,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '系统自动匹配 · 最快 5 分钟响应',
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(
                            Icons.arrow_forward_rounded,
                            color: Color(0xFFFF6B35),
                            size: 20,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 24),

                // 学科快捷筛选
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '热门学科',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    Text(
                      '查看全部',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: ['数学', '英语', '物理', '化学', '语文', '编程'].map((subject) {
                    final colors = {
                      '数学': const Color(0xFFE3F2FD),
                      '英语': const Color(0xFFFFF3E0),
                      '物理': const Color(0xFFE8F5E9),
                      '化学': const Color(0xFFFCE4EC),
                      '语文': const Color(0xFFF3E5F5),
                      '编程': const Color(0xFFE0F7FA),
                    };
                    final textColors = {
                      '数学': const Color(0xFF1565C0),
                      '英语': const Color(0xFFE65100),
                      '物理': const Color(0xFF2E7D32),
                      '化学': const Color(0xFFC62828),
                      '语文': const Color(0xFF6A1B9A),
                      '编程': const Color(0xFF00838F),
                    };
                    return GestureDetector(
                      onTap: () => context.push('/student/publish'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: colors[subject],
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          subject,
                          style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: textColors[subject],
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 24),

                // 最近急诊单标题
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '最近急诊单',
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: Colors.grey.shade800,
                      ),
                    ),
                    Text(
                      '共 12 单',
                      style: TextStyle(
                        fontSize: 13,
                        color: Colors.grey.shade500,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _RecentOrder(
                  title: '数学·二次函数压轴题',
                  teacher: '张老师',
                  status: '已解答',
                  rating: 10,
                  time: '2小时前',
                ),
                _RecentOrder(
                  title: '英语·完形填空技巧',
                  teacher: '李老师',
                  status: '解答中',
                  rating: 0,
                  time: '30分钟前',
                ),
                _RecentOrder(
                  title: '物理·力学综合题',
                  teacher: '王老师',
                  status: '已完成',
                  rating: 9,
                  time: '昨天',
                ),
                _RecentOrder(
                  title: '化学·有机推断题',
                  teacher: '陈老师',
                  status: '已完成',
                  rating: 9,
                  time: '昨天',
                ),
                _RecentOrder(
                  title: '语文·作文批改',
                  teacher: '赵老师',
                  status: '已解答',
                  rating: 10,
                  time: '2天前',
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;
  const _StatCard({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withValues(alpha: 0.15)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 22),
          const SizedBox(height: 6),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w700,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

class _RecentOrder extends StatelessWidget {
  final String title;
  final String teacher;
  final String status;
  final int rating;
  final String time;
  const _RecentOrder({
    required this.title,
    required this.teacher,
    required this.status,
    required this.rating,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final isCompleted = status == '已完成' || status == '已解答';
    final color = isCompleted
        ? const Color(0xFF4CAF50)
        : const Color(0xFFFF9800);
    final bgColor = isCompleted
        ? const Color(0xFFF1F8E9)
        : const Color(0xFFFFF8E1);
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                isCompleted ? Icons.check_rounded : Icons.pending_rounded,
                color: color,
                size: 22,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      Text(
                        teacher,
                        style: TextStyle(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        width: 3,
                        height: 3,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade400,
                          shape: BoxShape.circle,
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 6,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(4),
                        ),
                        child: Text(
                          status,
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: color,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (rating > 0)
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.star_rounded,
                        color: Color(0xFFFFB300),
                        size: 16,
                      ),
                      const SizedBox(width: 2),
                      Text(
                        '$rating',
                        style: const TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 14,
                          color: Color(0xFFFFB300),
                        ),
                      ),
                    ],
                  )
                else
                  Text(
                    '待评价',
                    style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
                  ),
                const SizedBox(height: 2),
                Text(
                  time,
                  style: TextStyle(fontSize: 11, color: Colors.grey.shade400),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _TeacherListTab extends StatelessWidget {
  const _TeacherListTab();

  final _teachers = const [
    {
      'name': '张老师',
      'school': '清华大学',
      'rating': '9.6',
      'orders': '328',
      'time': '15分钟',
      'subject': '数学',
      'badge': '金牌',
    },
    {
      'name': '李老师',
      'school': '北京大学',
      'rating': '9.4',
      'orders': '256',
      'time': '20分钟',
      'subject': '英语',
      'badge': '人气',
    },
    {
      'name': '王老师',
      'school': '复旦大学',
      'rating': '9.2',
      'orders': '198',
      'time': '12分钟',
      'subject': '物理',
      'badge': '快速',
    },
    {
      'name': '陈老师',
      'school': '上海交大',
      'rating': '9.0',
      'orders': '156',
      'time': '18分钟',
      'subject': '化学',
      'badge': '耐心',
    },
    {
      'name': '赵老师',
      'school': '浙江大学',
      'rating': '8.8',
      'orders': '132',
      'time': '25分钟',
      'subject': '语文',
      'badge': '细致',
    },
    {
      'name': '孙老师',
      'school': '南京大学',
      'rating': '8.6',
      'orders': '98',
      'time': '22分钟',
      'subject': '编程',
      'badge': '专业',
    },
  ];

  final _badgeColors = const {
    '金牌': Color(0xFFFFB300),
    '人气': Color(0xFFE91E63),
    '快速': Color(0xFF00BCD4),
    '耐心': Color(0xFF8BC34A),
    '细致': Color(0xFF9C27B0),
    '专业': Color(0xFF3F51B5),
  };

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        SliverOverlapInjector(
          handle: ExtendedNestedScrollView.sliverOverlapAbsorberHandleFor(
            context,
          ),
        ),
        SliverPadding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          sliver: SliverList.builder(
            itemCount: _teachers.length,
            itemBuilder: (context, index) {
              final t = _teachers[index];
              final badgeColor =
                  _badgeColors[t['badge']] ?? const Color(0xFFFF6B35);
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 6,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Material(
                    color: Colors.transparent,
                    borderRadius: BorderRadius.circular(16),
                    child: InkWell(
                      onTap: () => context.push('/teacher/profile'),
                      borderRadius: BorderRadius.circular(16),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                // 头像
                                Stack(
                                  children: [
                                    Container(
                                      width: 50,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(
                                          begin: Alignment.topLeft,
                                          end: Alignment.bottomRight,
                                          colors: [
                                            Colors.orange.shade300,
                                            Colors.orange.shade600,
                                          ],
                                        ),
                                        borderRadius: BorderRadius.circular(14),
                                      ),
                                      child: Center(
                                        child: Text(
                                          t['name']!.substring(0, 1),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 22,
                                          ),
                                        ),
                                      ),
                                    ),
                                    Positioned(
                                      right: -2,
                                      bottom: -2,
                                      child: Container(
                                        width: 18,
                                        height: 18,
                                        decoration: const BoxDecoration(
                                          color: Colors.green,
                                          shape: BoxShape.circle,
                                        ),
                                        child: const Icon(
                                          Icons.check,
                                          size: 12,
                                          color: Colors.white,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Text(
                                            t['name']!,
                                            style: const TextStyle(
                                              fontSize: 16,
                                              fontWeight: FontWeight.w700,
                                            ),
                                          ),
                                          const SizedBox(width: 6),
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 6,
                                              vertical: 2,
                                            ),
                                            decoration: BoxDecoration(
                                              color: badgeColor.withValues(
                                                alpha: 0.12,
                                              ),
                                              borderRadius:
                                                  BorderRadius.circular(4),
                                            ),
                                            child: Text(
                                              t['badge']!,
                                              style: TextStyle(
                                                fontSize: 10,
                                                fontWeight: FontWeight.w600,
                                                color: badgeColor,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        t['school']!,
                                        style: TextStyle(
                                          fontSize: 13,
                                          color: Colors.grey.shade600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                // 评分
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        const Icon(
                                          Icons.star_rounded,
                                          color: Color(0xFFFFB300),
                                          size: 18,
                                        ),
                                        const SizedBox(width: 2),
                                        Text(
                                          t['rating']!,
                                          style: const TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 16,
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(height: 2),
                                    Text(
                                      '${t['orders']}单',
                                      style: TextStyle(
                                        fontSize: 11,
                                        color: Colors.grey.shade500,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 14),
                            // 底部标签栏
                            Row(
                              children: [
                                _InfoChip(
                                  icon: Icons.book_outlined,
                                  label: t['subject']!,
                                ),
                                const SizedBox(width: 8),
                                _InfoChip(
                                  icon: Icons.access_time,
                                  label: '约${t['time']}响应',
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(
                                      0xFFFF6B35,
                                    ).withValues(alpha: 0.1),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: const Text(
                                    '立即咨询',
                                    style: TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFFFF6B35),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SliverPadding(padding: EdgeInsets.only(bottom: 80)),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  const _InfoChip({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 13, color: Colors.grey.shade600),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(fontSize: 11, color: Colors.grey.shade700),
          ),
        ],
      ),
    );
  }
}
