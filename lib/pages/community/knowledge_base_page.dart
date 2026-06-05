import 'package:flutter/material.dart';

class KnowledgeBasePage extends StatefulWidget {
  const KnowledgeBasePage({super.key});

  @override
  State<KnowledgeBasePage> createState() => _KnowledgeBasePageState();
}

class _KnowledgeBasePageState extends State<KnowledgeBasePage> {
  final _categories = ['数学', '英语', '物理', '化学', '生物'];
  String _selected = '数学';

  final _articles = const [
    {'title': '二次函数最值问题通用解法', 'views': '1.2k', 'rating': '9.8'},
    {'title': '三角函数和差化积公式推导', 'views': '856', 'rating': '9.5'},
    {'title': '立体几何辅助线添加技巧', 'views': '723', 'rating': '9.6'},
    {'title': '概率统计常见误区解析', 'views': '612', 'rating': '9.3'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('常见急诊知识库'),
        centerTitle: true,
        actions: [IconButton(icon: const Icon(Icons.search), onPressed: () {})],
      ),
      body: Column(
        children: [
          // 分类 Tab
          SizedBox(
            height: 48,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              children: _categories.map((c) {
                final isSelected = c == _selected;
                return Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(c),
                    selected: isSelected,
                    onSelected: (_) => setState(() => _selected = c),
                  ),
                );
              }).toList(),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _articles.length,
              itemBuilder: (context, index) {
                final a = _articles[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: Container(
                      width: 40, height: 40,
                      decoration: BoxDecoration(
                        color: Colors.orange.shade50,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(Icons.article, color: Colors.orange),
                    ),
                    title: Text(a['title']!),
                    subtitle: Row(children: [
                      const Icon(Icons.visibility, size: 14, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text('${a['views']}次', style: const TextStyle(color: Colors.grey, fontSize: 12)),
                      const SizedBox(width: 12),
                      const Icon(Icons.star, size: 14, color: Colors.amber),
                      const SizedBox(width: 4),
                      Text(a['rating']!, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                    ]),
                    trailing: const Icon(Icons.bookmark_border),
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
