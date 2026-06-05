import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class CallPage extends StatefulWidget {
  const CallPage({super.key});

  @override
  State<CallPage> createState() => _CallPageState();
}

class _CallPageState extends State<CallPage> {
  int _seconds = 0;
  Timer? _timer;
  bool _started = false;
  bool _confirmed = false;

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _startCall() {
    setState(() => _started = true);
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      setState(() => _seconds++);
    });
  }

  String get _timeDisplay {
    final min = _seconds ~/ 60;
    final sec = _seconds % 60;
    return '${min.toString().padLeft(2, '0')}:${sec.toString().padLeft(2, '0')}';
  }

  double get _estimatedCost {
    // Assume 10 yuan for 5 minutes video
    return (_seconds / 60).clamp(0, 5) * 2 + 2; // base 2 yuan deposit
  }

  @override
  Widget build(BuildContext context) {
    if (!_confirmed) {
      return Scaffold(
        appBar: AppBar(title: const Text('视频通话'), centerTitle: true),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.videocam, size: 64, color: Colors.orange),
                const SizedBox(height: 24),
                const Text('准备开始通话', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.red.shade50,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.red.shade200),
                  ),
                  child: const Column(
                    children: [
                      Row(children: [
                        Icon(Icons.warning, color: Colors.red, size: 20),
                        SizedBox(width: 8),
                        Expanded(child: Text('本次通话将扣除尾款（8元），通话结束后确认支付', style: TextStyle(color: Colors.red))),
                      ]),
                      SizedBox(height: 8),
                      Row(children: [
                        Icon(Icons.info_outline, color: Colors.grey, size: 20),
                        SizedBox(width: 8),
                        Expanded(child: Text('超时将按 2元/分钟 计费', style: TextStyle(color: Colors.grey, fontSize: 13))),
                      ]),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () => setState(() => _confirmed = true),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('确认并开始通话', style: TextStyle(fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: Column(
          children: [
            // 计时器
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(children: [
                      const Icon(Icons.fiber_manual_record, color: Colors.white, size: 12),
                      const SizedBox(width: 4),
                      Text(_timeDisplay, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ]),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade800,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text('预估费用 ¥${_estimatedCost.toStringAsFixed(2)}',
                        style: const TextStyle(color: Colors.white70, fontSize: 13)),
                  ),
                ],
              ),
            ),
            const Spacer(),
            // 对方画面（模拟）
            Container(
              width: double.infinity,
              height: 300,
              color: Colors.grey.shade900,
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircleAvatar(radius: 40, backgroundColor: Colors.orange, child: Icon(Icons.person, size: 48, color: Colors.white)),
                    SizedBox(height: 12),
                    Text('张老师', style: TextStyle(color: Colors.white70, fontSize: 18)),
                  ],
                ),
              ),
            ),
            // 自己小窗
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Container(
                  width: 120, height: 160,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade800,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.grey.shade600),
                  ),
                  child: const Center(child: Text('你', style: TextStyle(color: Colors.white54))),
                ),
              ),
            ),
            const SizedBox(height: 24),
            // 控制按钮
            if (!_started)
              ElevatedButton.icon(
                onPressed: _startCall,
                icon: const Icon(Icons.call, color: Colors.green),
                label: const Text('开始通话'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black),
              )
            else
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  _CallButton(icon: Icons.mic_off, label: '静音', onTap: () {}),
                  _CallButton(icon: Icons.videocam_off, label: '关视频', onTap: () {}),
                  _CallButton(
                    icon: Icons.call_end,
                    label: '挂断',
                    color: Colors.red,
                    onTap: () => context.push('/student/payment-review'),
                  ),
                  _CallButton(icon: Icons.swap_horiz, label: '切换', onTap: () {}),
                ],
              ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
}

class _CallButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color? color;
  final VoidCallback onTap;
  const _CallButton({required this.icon, required this.label, this.color, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: (color ?? Colors.white).withValues(alpha: 0.2),
            child: Icon(icon, color: color ?? Colors.white),
          ),
          const SizedBox(height: 4),
          Text(label, style: TextStyle(color: color ?? Colors.white70, fontSize: 12)),
        ],
      ),
    );
  }
}
