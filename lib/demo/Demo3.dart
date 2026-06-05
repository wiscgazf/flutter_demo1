import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:swipeable_page_route/swipeable_page_route.dart';

class Demo3Page extends StatefulWidget {
  const Demo3Page({super.key});

  @override
  State<StatefulWidget> createState() => _Demo3PageState();
}

class _Demo3PageState extends State<Demo3Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MorphingAppBar(
        toolbarHeight: 50,
        title: Text('demo3'),
        leading: IconButton(
          onPressed: () {
            context.pop();
          },
          icon: Icon(Icons.arrow_back),
        ),
        backgroundColor: Colors.red.shade50,
        surfaceTintColor: Colors.transparent,
        actions: [
          Builder(
            builder: (BuildContext context) {
              return IconButton(
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
                icon: Icon(Icons.add),
              );
            },
          ),
        ],
      ),
      bottomSheet: Container(
        height: 50,
        decoration: BoxDecoration(
          color: Colors.red,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16),
            topRight: Radius.circular(16),
          ),
        ),
      ),
      drawer: _DrawerWrap(),
      body: SingleChildScrollView(
        padding: EdgeInsets.only(bottom: 50),
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 10,
          runSpacing: 20,
          children: [
            Container(
              width: double.infinity,
              height: 300,
              color: Colors.amberAccent,
              child: DefaultTextStyle(
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text('1'),
                    Positioned(left: 18, child: Text('2')),
                    Positioned(top: 18, child: Text('3')),
                  ],
                ),
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(color: Colors.red),
              child: Center(child: Text('aa'), widthFactor: 1, heightFactor: 1),
            ),
            Text('444'),
            Container(
              margin: EdgeInsets.only(top: 50.0, left: 120.0),
              constraints: BoxConstraints.tightFor(
                width: 200.0,
                height: 150.0,
              ), //卡片大小
              decoration: BoxDecoration(
                //背景装饰
                gradient: RadialGradient(
                  //背景径向渐变
                  colors: [Colors.red, Colors.orange],
                  center: Alignment.topLeft,
                  radius: .98,
                ),
                boxShadow: [
                  //卡片阴影
                  BoxShadow(
                    color: Colors.black54,
                    offset: Offset(2.0, 2.0),
                    blurRadius: 4.0,
                  ),
                ],
              ),
              transform: Matrix4.rotationZ(.2), //卡片倾斜变换
              alignment: Alignment.center, //卡片内文字居中
              child: Text(
                //卡片文字
                "5.20",
                style: TextStyle(color: Colors.white, fontSize: 40.0),
              ),
            ),
            Container(
              height: 300,
              color: Colors.greenAccent,
              child: FittedBox(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text('11111111111111111111'),
                    Text('22222222222222222222'),
                    Text('33333333333333333333'),
                  ],
                ),
              ),
            ),
            Container(
              height: 300,
              color: Colors.amberAccent,
              child: LayoutBuilder(
                builder: (BuildContext context, BoxConstraints constraints) {
                  return FittedBox(
                    fit: BoxFit.contain,
                    child: ConstrainedBox(
                      constraints: constraints.copyWith(
                        minWidth: constraints.maxWidth,
                        maxWidth: double.infinity,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text('1111111'),
                          Text('2222222'),
                          Text('3333333'),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _DrawerWrap extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MediaQuery.removePadding(
      context: context,
      child: Drawer(
        child: Column(
          children: [
            Container(
              height: 120,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.yellow, Colors.deepOrange],
                ),
              ),
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                children: [
                  ClipOval(
                    child: Image.asset(
                      'assets/img/11.png',
                      width: 50,
                      height: 50,
                      fit: BoxFit.cover,
                    ),
                  ),
                  SizedBox(width: 16),
                  Text(
                    'Wendux',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                itemBuilder: (BuildContext context, int index) {
                  return ListTile(title: Text('Data$index'));
                },
                itemCount: 20,
              ),
            ),
          ],
        ),
      ),
      removeTop: true,
    );
  }
}
