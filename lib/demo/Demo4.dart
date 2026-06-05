import 'package:extended_nested_scroll_view/extended_nested_scroll_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_demo1/widgets/fixed_width_underline_tab_indicator.dart';
import 'package:flutter_demo1/widgets/keep_alive_wrap.dart';
import 'package:flutter_demo1/widgets/scale_tabbar.dart';

class Demo4Page extends StatefulWidget {
  const Demo4Page({super.key});

  @override
  State<StatefulWidget> createState() => _Demo4PageState();
}

class _Demo4PageState extends State<Demo4Page> {
  final _tabs = ['事实新闻', '旅游', '八卦闻'];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: _tabs.length,
      child: Scaffold(
        body: ExtendedNestedScrollView(
          floatHeaderSlivers: true,
          onlyOneScrollInBody: true,
          physics: ClampingScrollPhysics(),
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return [
              SliverOverlapAbsorber(
                handle: ExtendedNestedScrollView.sliverOverlapAbsorberHandleFor(
                  context,
                ),
                sliver: SliverAppBar(
                  title: const Text('Demo4'),
                  pinned: true,
                  floating: true,
                  snap: false,
                  bottom: PreferredSize(
                    preferredSize: Size(double.infinity, 50),
                    child: ScaleTabBar(
                      labelFontSize: 18,
                      indicator: FixedWidthUnderlineTabIndicator(
                        borderSide: BorderSide(width: 2, color: Colors.blue),
                        width: 20,
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(6),
                          right: Radius.circular(6),
                        ),
                      ),
                      labelColor: Colors.blue,
                      unselectedLabelStyle: TextStyle(fontSize: 14),
                      tabs: _tabs.map((val) => Tab(text: val)).toList(),
                    ),
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: _tabs.map((el) {
              return KeepAliveWrap(
                child: el == '事实新闻'
                    ? const _NewsCategoryPage()
                    : _PageViewItem(text: el),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

// ==================== 事实新闻：左侧分类 + 右侧内容（外卖风格） ====================
class _NewsCategoryPage extends StatefulWidget {
  const _NewsCategoryPage();

  @override
  State<_NewsCategoryPage> createState() => _NewsCategoryPageState();
}

class _NewsCategoryPageState extends State<_NewsCategoryPage> {
  int _selectedIndex = 0;

  final _categories = const [
    {'name': '推荐', 'icon': Icons.star},
    {'name': '国内', 'icon': Icons.flag},
    {'name': '国际', 'icon': Icons.public},
    {'name': '科技', 'icon': Icons.devices},
    {'name': '财经', 'icon': Icons.trending_up},
    {'name': '体育', 'icon': Icons.sports_soccer},
    {'name': '娱乐', 'icon': Icons.movie},
    {'name': '军事', 'icon': Icons.shield},
    {'name': '教育', 'icon': Icons.school},
    {'name': '健康', 'icon': Icons.favorite},
    {'name': '汽车', 'icon': Icons.directions_car},
    {'name': '房产', 'icon': Icons.house},
  ];

  final _newsItems = List.generate(
    20,
    (i) => {
      'title': '新闻标题 ${i + 1}——这是一条很有意思的新闻',
      'source': '来源：新华网',
      'time': '${i + 1}小时前',
      'image': null,
    },
  );

  @override
  Widget build(BuildContext context) {
    // 动态获取 SliverOverlap 高度，响应 pinned/floating AppBar 折叠变化
    final handle = ExtendedNestedScrollView.sliverOverlapAbsorberHandleFor(context);
    return ListenableBuilder(
      listenable: handle,
      builder: (context, _) {
        final topInset = handle.layoutExtent ?? 0.0;
        return Row(
          children: [
            // 左侧分类列表
            Container(
              width: 90,
              color: Colors.grey.shade100,
              child: ListView.builder(
                padding: EdgeInsets.only(top: topInset),
            itemCount: _categories.length,
            itemBuilder: (_, i) {
              final selected = i == _selectedIndex;
              return GestureDetector(
                onTap: () => setState(() => _selectedIndex = i),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  decoration: BoxDecoration(
                    color: selected ? Colors.white : Colors.transparent,
                    border: Border(
                      left: BorderSide(
                        color: selected
                            ? const Color(0xFFFF6B35)
                            : Colors.transparent,
                        width: 3,
                      ),
                    ),
                  ),
                  child: Column(
                    children: [
                      Icon(
                        _categories[i]['icon'] as IconData,
                        size: 20,
                        color: selected
                            ? const Color(0xFFFF6B35)
                            : Colors.grey.shade500,
                      ),
                      const SizedBox(height: 4),
                      Text(
                        _categories[i]['name'] as String,
                        style: TextStyle(
                          fontSize: 12,
                          color: selected
                              ? const Color(0xFFFF6B35)
                              : Colors.grey.shade600,
                          fontWeight: selected
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),

        // 右侧内容
        Expanded(
          child: ListView.builder(
            padding: EdgeInsets.only(
              top: topInset,
              left: 12,
              right: 12,
              bottom: 12,
            ),
            itemCount: _newsItems.length,
            itemBuilder: (_, i) {
              final item = _newsItems[i];
              return Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.grey.shade200,
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            item['title'] as String,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.w500,
                              height: 1.4,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            children: [
                              Text(
                                item['source'] as String,
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Text(
                                item['time'] as String,
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 80,
                      height: 60,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        Icons.image,
                        color: Colors.grey.shade400,
                        size: 28,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
      },
    );
  }
}

class _PageViewItem extends StatelessWidget {
  const _PageViewItem({super.key, this.text = ''});

  final String text;

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: ClampingScrollPhysics(),
      slivers: [
        SliverOverlapInjector(
          handle: ExtendedNestedScrollView.sliverOverlapAbsorberHandleFor(
            context,
          ),
        ),
        SliverList.builder(
          itemCount: 30,
          itemBuilder: (BuildContext context, int index) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                border: Border(
                  bottom: BorderSide(color: Colors.blueGrey.shade50),
                ),
              ),
              child: ListTile(title: Text('data--${text}---${index}')),
            );
          },
        ),
        SliverFixedExtentList.builder(
          itemBuilder: (BuildContext context, int index) {
            return Container(
              height: 50,
              padding: EdgeInsets.all(16),
              color: Colors.blue.withAlpha(50),
              child: Text('data--$text'),
            );
          },
          itemExtent: 50,
          itemCount: 30,
        ),
      ],
    );
  }
}

// 自定义 delegate，控制 TabBar 的高度和行为
class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  final TabBar tabBar;

  _SliverTabBarDelegate(this.tabBar);

  @override
  double get minExtent => tabBar.preferredSize.height;

  @override
  double get maxExtent => tabBar.preferredSize.height;

  @override
  Widget build(
    BuildContext context,
    double shrinkOffset,
    bool overlapsContent,
  ) {
    // 设置背景色，避免滚动时内容透出
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor,
      child: tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) {
    return tabBar != oldDelegate.tabBar;
  }
}
