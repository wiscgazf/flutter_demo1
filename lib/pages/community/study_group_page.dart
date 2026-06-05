import 'package:flutter/material.dart';

class StudyGroupPage extends StatelessWidget {
  const StudyGroupPage({super.key});

  final _groups = const [
    {'name': '高考数学冲刺小分队', 'members': '28人', 'subject': '数学', 'grade': '高三', 'active': '活跃'},
    {'name': '高中物理互助组', 'members': '15人', 'subject': '物理', 'grade': '高一~高三', 'active': '活跃'},
    {'name': '英语完形填空专练组', 'members': '22人', 'subject': '英语', 'grade': '高二', 'active': '一般'},
    {'name': '化学方程式记忆小组', 'members': '18人', 'subject': '化学', 'grade': '高一', 'active': '活跃'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('学习伙伴组队'), centerTitle: true),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('创建小组'),
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 说明卡片
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Colors.blue, Colors.blueAccent]),
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(children: [Icon(Icons.group, color: Colors.white, size: 28), SizedBox(width: 8), Text('学习伙伴组队', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold))]),
                SizedBox(height: 8),
                Text('与同年级、同科目的同学组队学习，互相监督，共同进步。组队成员可共享知识库和错题本。', style: TextStyle(color: Colors.white70, fontSize: 14)),
              ],
            ),
          ),
          const SizedBox(height: 16),

          const Text('推荐小组', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),

          ..._groups.map((g) => Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {},
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(child: Text(g['name']!, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: g['active'] == '活跃' ? Colors.green.shade50 : Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(g['active']!, style: TextStyle(
                            color: g['active'] == '活跃' ? Colors.green : Colors.grey,
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          )),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Chip(label: Text(g['subject']!), avatar: const Icon(Icons.book, size: 16)),
                        const SizedBox(width: 8),
                        Chip(label: Text(g['grade']!), avatar: const Icon(Icons.school, size: 16)),
                        const Spacer(),
                        Text('${g['members']}成员', style: const TextStyle(color: Colors.grey, fontSize: 13)),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {},
                        child: const Text('申请加入'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          )),
        ],
      ),
    );
  }
}
