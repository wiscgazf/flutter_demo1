import 'package:flutter/material.dart';

class ErrorBookPage extends StatefulWidget {
  const ErrorBookPage({super.key});

  @override
  State<ErrorBookPage> createState() => _ErrorBookPageState();
}

class _ErrorBookPageState extends State<ErrorBookPage> {
  String _subject = '全部';

  final _errors = const [
    {'subject': '数学', 'question': '二次函数 f(x)=ax²+bx+c 在区间[-1,2]上最值', 'date': '2026-05-28', 'reviewed': false},
    {'subject': '数学', 'question': '三角函数和差化积公式应用', 'date': '2026-05-25', 'reviewed': true},
    {'subject': '英语', 'question': '完形填空上下文逻辑推断', 'date': '2026-05-27', 'reviewed': false},
    {'subject': '物理', 'question': '牛顿第二定律综合应用题', 'date': '2026-05-20', 'reviewed': true},
    {'subject': '化学', 'question': '有机化学推断题思路', 'date': '2026-05-18', 'reviewed': true},
  ];

  @override
  Widget build(BuildContext context) {
    final filtered = _subject == '全部'
        ? _errors
        : _errors.where((e) => e['subject'] == _subject).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('错题本'),
        centerTitle: true,
        actions: [
          IconButton(icon: const Icon(Icons.auto_fix_high), onPressed: () {}, tooltip: '自动生成'),
        ],
      ),
      body: Column(
        children: [
          // 统计
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            color: Colors.blue.shade50,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _ErrorStat(label: '总错题', value: '${_errors.length}'),
                _ErrorStat(label: '未复习', value: '${_errors.where((e) => !(e['reviewed'] as bool)).length}'),
                _ErrorStat(label: '已复习', value: '${_errors.where((e) => e['reviewed'] as bool).length}'),
              ],
            ),
          ),
          // 筛选
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(12),
            child: Row(
              children: ['全部', '数学', '英语', '物理', '化学'].map((s) {
                final selected = s == _subject;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(s),
                    selected: selected,
                    onSelected: (_) => setState(() => _subject = s),
                  ),
                );
              }).toList(),
            ),
          ),
          // 错题列表
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final e = filtered[index];
                final reviewed = e['reviewed'] as bool;
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(children: [
                              Chip(label: Text(e['subject'] as String), materialTapTargetSize: MaterialTapTargetSize.shrinkWrap),
                              const SizedBox(width: 8),
                              Text(e['date'] as String, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                            ]),
                            Icon(
                              reviewed ? Icons.check_circle : Icons.radio_button_unchecked,
                              color: reviewed ? Colors.green : Colors.grey,
                              size: 20,
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(e['question'] as String, style: const TextStyle(fontSize: 15)),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            TextButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.visibility, size: 18),
                              label: const Text('查看解答'),
                            ),
                            const SizedBox(width: 8),
                            TextButton.icon(
                              onPressed: () {},
                              icon: Icon(reviewed ? Icons.refresh : Icons.check, size: 18),
                              label: Text(reviewed ? '重新复习' : '标记已复习'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _ErrorStat extends StatelessWidget {
  final String label;
  final String value;
  const _ErrorStat({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
        Text(label, style: const TextStyle(color: Colors.grey, fontSize: 13)),
      ],
    );
  }
}
