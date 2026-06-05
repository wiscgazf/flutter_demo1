import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class PublishOrderPage extends StatefulWidget {
  const PublishOrderPage({super.key});

  @override
  State<PublishOrderPage> createState() => _PublishOrderPageState();
}

class _PublishOrderPageState extends State<PublishOrderPage> with TickerProviderStateMixin {
  int _currentStep = 0;
  bool _forward = true;
  String _method = 'async';
  String _teacher = 'system';

  final _stepTitles = const ['输入问题', '选择解答方式', '选择老师', '确认支付'];

  final _methods = const [
    {'id': 'async', 'title': '异步解答', 'desc': '文字+图片/录屏', 'price': '2元', 'deposit': '0.4元', 'tail': '1.6元', 'icon': Icons.chat},
    {'id': 'voice', 'title': '语音通话', 'desc': '5分钟内', 'price': '6元', 'deposit': '1.2元', 'tail': '4.8元', 'icon': Icons.phone},
    {'id': 'video', 'title': '视频通话', 'desc': '5分钟内', 'price': '10元', 'deposit': '2元', 'tail': '8元', 'icon': Icons.videocam},
  ];

  // PageView 滑动
  late final AnimationController _slideCtrl;
  int? _outgoingStep;

  @override
  void initState() {
    super.initState();
    _slideCtrl = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    )..addStatusListener((s) {
        if (s == AnimationStatus.completed) {
          setState(() => _outgoingStep = null);
          _slideCtrl.reset();
        }
      });
  }

  @override
  void dispose() {
    _slideCtrl.dispose();
    super.dispose();
  }

  void _go(int step) {
    setState(() {
      _outgoingStep = _currentStep;
      _forward = step > _currentStep;
      _currentStep = step;
    });
    _slideCtrl.forward(from: 0);
  }

  void _next() {
    if (_currentStep < 3) _go(_currentStep + 1);
    if (_currentStep == 3) _showDepositDialog();
  }

  void _back() {
    if (_currentStep > 0) _go(_currentStep - 1);
  }

  void _showDepositDialog() {
    final method = _methods.firstWhere((m) => m['id'] == _method);
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        title: const Text('确认支付定金'),
        content: Text('确认支付 ${method['deposit']} 定金？\n\n若老师未解答可全额退款'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text('取消')),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.push('/match/deposit-success');
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFF6B35),
              foregroundColor: Colors.white,
            ),
            child: const Text('确认支付'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('发布急诊单'), centerTitle: true),
      body: Column(
        children: [
          // 步骤指示器
          _buildStepBar(),
          const Divider(height: 1),

          // PageView 风格滑动内容区
          Expanded(child: _buildSlideArea()),

          // 底部按钮
          _buildBottomButtons(),
        ],
      ),
    );
  }

  Widget _buildStepBar() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      child: Row(
        children: List.generate(_stepTitles.length, (i) {
          final done = i < _currentStep;
          final active = i == _currentStep;
          return Expanded(
            child: Row(
              children: [
                if (i > 0)
                  Expanded(
                    child: Container(
                      height: 2,
                      color: done ? const Color(0xFFFF6B35) : Colors.grey.shade200,
                    ),
                  ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 32,
                      height: 32,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: done
                            ? const Color(0xFFFF6B35)
                            : active
                                ? const Color(0xFFFF6B35)
                                : Colors.grey.shade200,
                      ),
                      child: Center(
                        child: done
                            ? const Icon(Icons.check, color: Colors.white, size: 18)
                            : Text('${i + 1}',
                                style: TextStyle(
                                    color: active ? Colors.white : Colors.grey.shade500,
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold)),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      _stepTitles[i],
                      style: TextStyle(
                        fontSize: 11,
                        color: active || done ? const Color(0xFFFF6B35) : Colors.grey.shade400,
                        fontWeight: active ? FontWeight.bold : FontWeight.normal,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ],
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSlideArea() {
    return AnimatedBuilder(
      animation: _slideCtrl,
      builder: (_, __) {
        final out = _outgoingStep;
        if (out == null) return _buildStepContent(_currentStep);

        final outEnd = _forward ? -1.0 : 1.0;
        final inStart = _forward ? 1.0 : -1.0;

        final outAnim = _slideCtrl.drive(
          Tween(begin: 0.0, end: outEnd).chain(CurveTween(curve: Curves.easeInOut)),
        );
        final inAnim = _slideCtrl.drive(
          Tween(begin: inStart, end: 0.0).chain(CurveTween(curve: Curves.easeInOut)),
        );

        return ClipRect(
          child: Stack(
            children: [
              Positioned.fill(
                child: FractionalTranslation(
                  translation: Offset(outAnim.value, 0),
                  child: _buildStepContent(out),
                ),
              ),
              Positioned.fill(
                child: FractionalTranslation(
                  translation: Offset(inAnim.value, 0),
                  child: _buildStepContent(_currentStep),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildBottomButtons() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [BoxShadow(color: Colors.grey.shade200, blurRadius: 8, offset: const Offset(0, -2))],
      ),
      child: SafeArea(
        child: Row(
          children: [
            if (_currentStep > 0)
              Expanded(
                child: OutlinedButton(
                  onPressed: _back,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('上一步'),
                ),
              ),
            if (_currentStep > 0) const SizedBox(width: 12),
            Expanded(
              child: ElevatedButton(
                onPressed: _next,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6B35),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                child: Text(_currentStep < 3 ? '下一步' : '支付定金', style: const TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStepContent(int step) {
    switch (step) {
      case 0:
        return _Step1();
      case 1:
        return _Step2(
          method: _method,
          methods: _methods,
          onChanged: (v) => setState(() => _method = v),
        );
      case 2:
        return _Step3(
          teacher: _teacher,
          onChanged: (v) => setState(() => _teacher = v),
        );
      case 3:
        return const _Step4();
      default:
        return const SizedBox();
    }
  }
}

// ==================== Step 1 ====================
class _Step1 extends StatelessWidget {
  const _Step1();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('请描述你的问题', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('越详细越有助于老师理解', style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 16),
          TextField(
            maxLines: 6,
            decoration: InputDecoration(
              hintText: '例如：二次函数 f(x)=ax²+bx+c 在区间[-1,2]上的最值怎么求？',
              hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              contentPadding: const EdgeInsets.all(16),
            ),
          ),
          const SizedBox(height: 12),
          OutlinedButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.image_outlined),
            label: const Text('添加图片（可选）'),
            style: OutlinedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }
}

// ==================== Step 2 ====================
class _Step2 extends StatelessWidget {
  final String method;
  final List<Map<String, Object>> methods;
  final ValueChanged<String> onChanged;
  const _Step2({required this.method, required this.methods, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('选择解答方式', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('不同方式价格不同，定金为总价的20%', style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 16),
          ...methods.map((m) {
            final selected = method == m['id'];
            return GestureDetector(
              onTap: () => onChanged(m['id'] as String),
              child: Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: selected ? const Color(0xFFFFF5F0) : Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: selected ? const Color(0xFFFF6B35) : Colors.grey.shade200,
                    width: selected ? 1.5 : 1,
                  ),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: selected ? const Color(0xFFFF6B35).withValues(alpha: 0.1) : Colors.grey.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Icon(m['icon'] as IconData,
                          color: selected ? const Color(0xFFFF6B35) : Colors.grey, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(m['title'] as String,
                              style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: selected ? const Color(0xFF333333) : Colors.grey.shade700)),
                          const SizedBox(height: 2),
                          Text('${m['desc']} · 总价${m['price']}',
                              style: TextStyle(color: Colors.grey.shade500, fontSize: 13)),
                        ],
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text('定金${m['deposit']}',
                            style: TextStyle(color: Colors.red.shade400, fontSize: 13, fontWeight: FontWeight.w500)),
                        const SizedBox(height: 2),
                        Text('尾款${m['tail']}',
                            style: TextStyle(color: Colors.blue.shade400, fontSize: 13, fontWeight: FontWeight.w500)),
                      ],
                    ),
                    if (selected) const SizedBox(width: 8),
                    if (selected) const Icon(Icons.check_circle, color: Color(0xFFFF6B35), size: 22),
                  ],
                ),
              ),
            );
          }),
        ],
      ),
    );
  }
}

// ==================== Step 3 ====================
class _Step3 extends StatelessWidget {
  final String teacher;
  final ValueChanged<String> onChanged;
  const _Step3({required this.teacher, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('选择老师', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('选择解答你问题的老师', style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 16),
          _OptionCard(
            icon: Icons.auto_awesome,
            title: '系统自动匹配',
            subtitle: '优先匹配同年级+同教材+高分老师',
            selected: teacher == 'system',
            onTap: () => onChanged('system'),
          ),
          _OptionCard(
            icon: Icons.person_search,
            title: '指定老师',
            subtitle: '从老师列表中选择',
            selected: teacher == 'manual',
            onTap: () => onChanged('manual'),
          ),
          if (teacher == 'manual') ...[
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: () => context.push('/home'),
                icon: const Icon(Icons.search),
                label: const Text('去老师列表挑选'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  side: const BorderSide(color: Color(0xFFFF6B35)),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _OptionCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final bool selected;
  final VoidCallback onTap;
  const _OptionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: selected ? const Color(0xFFFFF5F0) : Colors.grey.shade50,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected ? const Color(0xFFFF6B35) : Colors.grey.shade200,
            width: selected ? 1.5 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFFF6B35).withValues(alpha: 0.1) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: selected ? const Color(0xFFFF6B35) : Colors.grey, size: 24),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                ],
              ),
            ),
            if (selected) const Icon(Icons.check_circle, color: Color(0xFFFF6B35), size: 22),
          ],
        ),
      ),
    );
  }
}

// ==================== Step 4 ====================
class _Step4 extends StatelessWidget {
  const _Step4();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('确认订单', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          const Text('请核对以下信息并支付定金', style: TextStyle(color: Colors.grey, fontSize: 13)),
          const SizedBox(height: 20),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF5F0),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFFF6B35).withValues(alpha: 0.2)),
            ),
            child: const Column(
              children: [
                _ConfirmRow(label: '解答方式', value: '异步解答（文字+图片）'),
                SizedBox(height: 12),
                _ConfirmRow(label: '匹配方式', value: '系统自动匹配'),
                SizedBox(height: 12),
                Divider(),
                SizedBox(height: 12),
                _ConfirmRow(label: '定金（20%）', value: '¥0.40', valueColor: Colors.red),
                SizedBox(height: 8),
                _ConfirmRow(label: '尾款', value: '¥1.60', valueColor: Colors.blue),
                SizedBox(height: 12),
                Divider(),
                SizedBox(height: 12),
                _ConfirmRow(label: '合计', value: '¥2.00'),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.orange.shade50,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Row(
              children: [
                Icon(Icons.info_outline, color: Colors.orange, size: 18),
                SizedBox(width: 8),
                Expanded(child: Text('若老师未解答，定金可全额退款', style: TextStyle(color: Colors.orange, fontSize: 13))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ConfirmRow extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;
  const _ConfirmRow({required this.label, required this.value, this.valueColor});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(color: Colors.grey.shade600, fontSize: 14)),
        Text(value, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: valueColor)),
      ],
    );
  }
}
