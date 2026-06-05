import 'package:flutter/material.dart';
import 'package:swipeable_page_route/swipeable_page_route.dart';

class Demo2Page extends StatefulWidget {
  const Demo2Page({super.key});

  @override
  State<StatefulWidget> createState() => _Demo2PageState();
}

class _Demo2PageState extends State<Demo2Page> {
  num _progress = 0;

  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      setState(() {
        if (_scrollController.position.maxScrollExtent <= 0) {
          _progress = 0;
          return;
        }
        final calcNum =
            (_scrollController.offset /
                _scrollController.position.maxScrollExtent) *
            100;
        _progress = calcNum.clamp(0, 100);
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: MorphingAppBar(
        title: Text('demo2'),
        backgroundColor: Colors.red.shade50,
        surfaceTintColor: Colors.transparent,
        actions: [
          SizedBox(
            width: 20,
            height: 20,
            child: CircularProgressIndicator(
              strokeWidth: 2,
              color: Colors.blue.shade300,
              value: _progress / 100,
            ),
          ),
          IconButton(onPressed: () {}, icon: Icon(Icons.add)),
        ],
      ),
      body: ListView.separated(
        controller: _scrollController,
        itemBuilder: (BuildContext context, int index) {
          return ListTile(
            title: Text('data$index'),
            subtitle: Text('索引$index'),
            style: ListTileStyle.list,
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/img/11.png', fit: BoxFit.cover),
            ),
            trailing: IconButton(
              onPressed: () {},
              icon: Icon(Icons.fingerprint, color: Colors.blue.shade200),
            ),
          );
        },
        itemCount: 50,
        separatorBuilder: (BuildContext context, int index) {
          return Divider(
            height: 1,
            color: Colors.blueGrey.shade100,
            indent: 16,
            endIndent: 16,
          );
        },
      ),
    );
  }
}
